From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] prosody: 0.11.9 -> 0.11.10
Date: Fri, 06 Aug 2021 20:13:19 +0000
Message-ID: <132898.c894495057@nixpkgs.nixlore.dev>
In-Reply-To: <132898@nixpkgs.nixlore.dev>
References: <132898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132898#issuecomment-894495057
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I finally understand what's happening here.

The self-signed cert is generated through a derivation resulting in the `/nix/store/a4q68bamnmls238a6izfyma1ymsn2b0g-selfSignedCerts` store path. This derivation is only depending on openssl and stdenv. It's also cached by the nixos cache. Meaning it's only rebuilt on a openssl (and its deps) or stdenv update.

If this don't get updated before the certificate EOL, we'll get a certificate expiration error. That's precisely what's happening here.

See

```
openssl x509 -enddate -noout -in /nix/store/a4q68bamnmls238a6izfyma1ymsn2b0g-selfSignedCerts/cert.pem
notAfter=Jul  1 20:15:01 2021 GMT
```

We can fix that by setting a really long expiration date during the cert generation. I'll post a PR doing that shortly.

In the meantime, LGTM. The issue is definitely not related with this PR.
