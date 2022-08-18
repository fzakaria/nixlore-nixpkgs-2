From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.14_=E2=86=92_2.10.0?=
Date: Thu, 18 Aug 2022 11:40:19 +0000
Message-ID: <187204.rc949024563@nixpkgs.nixlore.dev>
In-Reply-To: <187204.patch.b1f6c0325851@nixpkgs.nixlore.dev>
References: <187204@nixpkgs.nixlore.dev> <187204.patch.b1f6c0325851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187204#discussion_r949024563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -47,11 +50,22 @@ stdenv.mkDerivation rec {
> [...]
>      pkg-config
> -    autoreconfHook
> +    (autoreconfHook.override {
> +      automake = automake.overrideAttrs (attrs: {
> +        patches = attrs.patches or [ ] ++ [
> +          # Unable to find Python 3.10
> +          (fetchpatch {
> +            url = "https://github.com/autotools-mirror/automake/commit/930a9a73f4bb776ec334eff4cf6e182802841daa.patch";

Please love this to automake since we are rebuilding everything anyway. This is a general, annoying issue.
