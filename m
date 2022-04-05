From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nss: refactor into latest and esr
Date: Tue, 05 Apr 2022 23:04:47 +0000
Message-ID: <164511.c1089496003@nixpkgs.nixlore.dev>
In-Reply-To: <164511@nixpkgs.nixlore.dev>
References: <164511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164511#issuecomment-1089496003
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `firefox` stopped building on `staging` after eb9c616c79596c9ff43ec9e7ced46c4739a16047 `nss_latest: 3.76.1 -> 3.77`:

```
$ nix build -f. firefox
...
In file included from /build/firefox-98.0.2/security/certverifier/CertVerifier.cpp:14:
/build/firefox-98.0.2/security/manager/ssl/CSTrustDomain.h:50:28: error: no type named 'SignedDigest' in namespace 'mozilla::pkix'
      const mozilla::pkix::SignedDigest& signedDigest,
            ~~~~~~~~~~~~~~~^
...
```
