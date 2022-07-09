From: "IceCodeNew" <IceCodeNew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: Support `no-deprecated` & `no-tests`
Date: Sat, 09 Jul 2022 08:34:43 +0000
Message-ID: <180611.c1179505219@nixpkgs.nixlore.dev>
In-Reply-To: <180611@nixpkgs.nixlore.dev>
References: <180611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180611#issuecomment-1179505219
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested through commands
```shell
nix-channel --update
package_name=openssl
nix-build --no-out-link --expr "with import <nixpkgs> {}; (pkgsStatic.${package_name}).overrideAttrs (old: { configureFlags = (old.configureFlags or []) ++ [ \"no-tests\" \"no-deprecated\" ]; })"
```
