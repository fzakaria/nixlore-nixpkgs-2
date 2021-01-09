From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Sat, 09 Jan 2021 15:59:48 +0000
Message-ID: <101445.c757326969@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-757326969
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On another server than the one from https://github.com/NixOS/nixpkgs/pull/107769#pullrequestreview-558967458, I still get:

```
[INFO] [nh2.me] acme: Trying renewal with 716 hours remaining
[INFO] [nh2.me] acme: Obtaining bundled SAN certificate
acme: error: 400 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: JWS verification error, url:
```

In this case, however, the solution from @Ma27 in https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-692180005 did the trick:

```sh
# mv /var/lib/acme/.lego/accounts/69ee2edeb33d810e73af /var/lib/acme/.lego/accounts/69ee2edeb33d810e73af.bak
# mv /var/lib/acme/.lego/accounts/a08753dac6798f4adeab /var/lib/acme/.lego/accounts/a08753dac6798f4adeab.bak 
# systemd-tmpfiles --create
# systemctl start acme-nh2.me.service
```

This made it work.

---

In case it helps investigate, as shown I had 2 accounts in there: `69ee2edeb33d810e73af` and `a08753dac6798f4adeab`. However, they had the same config, except from different `/acct` IDs:

```diff
--- /var/lib/acme/.lego/accounts/69ee2edeb33d810e73af.bak/acme-v02.api.letsencrypt.org/mail@nh2.me/account.json	2020-12-30 04:40:25.969509647 +0100
+++ /var/lib/acme/.lego/accounts/a08753dac6798f4adeab.bak/acme-v02.api.letsencrypt.org/mail@nh2.me/account.json	2020-10-11 01:35:48.893562028 +0200
@@ -7,6 +7,6 @@
 				"mailto:mail@nh2.me"
 			]
 		},
-		"uri": "https://acme-v02.api.letsencrypt.org/acme/acct/107829998"
+		"uri": "https://acme-v02.api.letsencrypt.org/acme/acct/98961658"
 	}
 }
```

After the fix, comparing the new account (same ID as for one of the `.bak`s was generated, and the first 3 lines of the private key files are different):

```diff
diff -u -r /var/lib/acme/.lego/accounts/69ee2edeb33d810e73af/acme-v02.api.letsencrypt.org/mail@nh2.me/account.json /var/lib/acme/.lego/accounts/69ee2edeb33d810e73af.bak/acme-v02.api.letsencrypt.org/mail@nh2.me/account.json
--- /var/lib/acme/.lego/accounts/69ee2edeb33d810e73af/acme-v02.api.letsencrypt.org/mail@nh2.me/account.json	2021-01-09 16:53:07.062966048 +0100
+++ /var/lib/acme/.lego/accounts/69ee2edeb33d810e73af.bak/acme-v02.api.letsencrypt.org/mail@nh2.me/account.json	2020-12-30 04:40:25.969509647 +0100
@@ -7,6 +7,6 @@
 				"mailto:mail@nh2.me"
 			]
 		},
-		"uri": "https://acme-v02.api.letsencrypt.org/acme/acct/108892673"
+		"uri": "https://acme-v02.api.letsencrypt.org/acme/acct/107829998"
 	}
 }
```

Why isn't there anything printed in the error after `JWS verification error, url:`? Shouldn't there be a URL there, or is it the empty string?
