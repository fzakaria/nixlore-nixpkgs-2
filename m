From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_blackfire:_2.8.1_=E2=86=92_2.10.0?=
Date: Wed, 17 Aug 2022 12:32:17 +0000
Message-ID: <186922.rc947871738@nixpkgs.nixlore.dev>
In-Reply-To: <186922.rc946765604@nixpkgs.nixlore.dev>
References: <186922@nixpkgs.nixlore.dev> <186922.rc946765604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186922#discussion_r947871738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -8,37 +8,11 @@
> [...]
> -in
>  stdenv.mkDerivation rec {
>    pname = "blackfire";
> -  inherit version;
> +  version = "2.10.0";
>  
> -  src = sources.${stdenv.hostPlatform.system};
> +  src = passthru.sources.${stdenv.hostPlatform.system};

> Would not that be prevented by not evaluating on platforms not listed in `meta.platforms`?

but sometimes you want to evaluate (not build) the package on other platforms eg maintainer scripts or nixpkgs-review and that shouldn't fail.







> Not if you pass it to `mkDerivation` – then it will be forced to string in order so that it can be passed as environment variable to the builder.

oh, yeah for the updater script
