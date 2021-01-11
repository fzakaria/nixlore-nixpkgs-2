From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Mon, 11 Jan 2021 19:16:37 +0000
Message-ID: <101445.c758165083@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-758165083
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok! I figured out how to reproduce this from a working setup 🔥 

1. Switch to the LE staging server
2. Create a new certificate
3. Move `/var/lib/acme/.lego/accounts/$hash` to `$hash_before`
4. Run `systemctl clean --what=state acme-$cert.service; systemctl start acme-$cert.service`
5. **Copy** `/var/lib/acme/.lego/accounts/$hash` to `$hash_after`
6. Copy from the `_before` prefixed folder either `account.json` or the private key (one of them, either works) to the unprefixed `accounts/$hash/...subfolder...`
7. Delete `/var/lib/acme/.lego/$cert`
8. Run `systemctl start acme-$cert.service`

TL;DR If you end up in a situation where you have the wrong key for a given account, you get the exact error being shared around here.

```
Jan 11 19:10:44 gelandewagen acme-m1cr0man.com-start[30747]: 2021/01/11 19:10:44 Could not obtain certificates:
Jan 11 19:10:44 gelandewagen acme-m1cr0man.com-start[30747]:         acme: error: 400 :: POST :: https://acme-staging-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: JWS verification error, url:
```

Why this is happening is what really confuses me. This has been [demonstrated to happen naturally](https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-758080133) even when you only have 1 certificate involved, which rules out a multi-cert race condition. By virtue of the hashed folders, you can never really end up with stale data in your accounts folder.

Anyone that has an accounts directory that has this issue - can you please cat the key in your accounts folder and check it is not malformed? Also, can you compare the modify times of the account.json and the key file (they should be fairly close)? That's my best guess right now as to what the cause is.

What's nicer is that I _have_ found an elegant solution: If your key is not corrupt, then you can re-request the belonging account ID. To quote the [Let's Encrypt FAQ](https://letsencrypt.org/docs/account-id/):
```
If your ACME client does not record the account ID, you can retrieve it by submitting a new registration request with the same key.
```
To do this, simply delete the `account.json` in your accounts folder, and run a renew.
