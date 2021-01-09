From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Sat, 09 Jan 2021 19:04:34 +0000
Message-ID: <101445.c757352452@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-757352452
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On another server than the one from [#107769 (review)](https://github.com/NixOS/nixpkgs/pull/107769#pullrequestreview-558967458), I still get:

@m1cr0man and I debugged in a screenshare; writeup so far:

---

We searched for the `acme: error: ` error message in [`lego`](https://github.com/go-acme/lego/). From a quick grep, it could only be this one:

https://github.com/go-acme/lego/blob/4d4061ff4084b35eef68d22985f05e1986346f4b/acme/errors.go#L37

```go
func (p ProblemDetails) Error() string {
  msg := fmt.Sprintf("acme: error: %d", p.HTTPStatus)
```

Further down we found:

```go
  if len(p.Instance) == 0 {
    msg += ", url: " + p.Instance
  }
```

This looks wrong; why would you append a string if you know it has length 0?
Probably a typo for `!=`.

So we planned to reproduce it with a patched version of lego.


We moved the problematic account back into place:

```sh
cd /var/lib/acme/.lego/accounts
mv 69ee2edeb33d810e73af 69ee2edeb33d810e73af.working
rsync -av 69ee2edeb33d810e73af.bak/ 69ee2edeb33d810e73af/
```

`systemctl restart acme-nh2.me.service` did not renew because the cert was too new.

To force certifical renewal, we did:

```sh
cd /var/lib/acme/.lego/nh2.me/549839e4ae8616de7ad5
mv nh2.me.crt nh2.me.crt.moved
```

and `systemctl restart acme-nh2.me.service` again. That reproduced the error successfully:

```sh
acme: error: 400 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: JWS verification error, url:
```


Fixing the `!=` bug above just showed that `p.Instance` was indeed the empty string, so no further info from that.

The Response body was:

```
{
  "type": "urn:ietf:params:acme:error:malformed",
  "detail": "JWS verification error",
  "status": 400
}
```

So while the fixed bug is nice (upstream PR https://github.com/go-acme/lego/pull/1327), it doesn't tell us anything new, we have to debug further why LetsEncrypt gives a verification error.
