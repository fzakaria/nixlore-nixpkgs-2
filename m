From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: patch missing store path references
Date: Tue, 26 Sep 2023 18:37:04 +0000
Message-ID: <257462.rc1337632982@nixpkgs.nixlore.dev>
In-Reply-To: <257462.patch.c3bd4f19ef00@nixpkgs.nixlore.dev>
References: <257462@nixpkgs.nixlore.dev> <257462.patch.c3bd4f19ef00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257462#discussion_r1337632982
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fakeroot/default.nix b/pkgs/tools/system/fakeroot/default.nix
> @@ -39,16 +42,23 @@ stdenv.mkDerivation rec {
> [...]
> +      -e 's@cut@${coreutils}/bin/cut@g' \
> +      ${pname}-${version}/scripts/fakeroot.in
>    '';
>  
>    passthru = {
>      tests = {
> +      version = testers.testVersion {
> +        package = fakeroot;

Nit: I think this is where we should use finalAttrs.finalPackage, to test the actual final package in case the user applied overrides.
