From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_blackfire:_2.8.1_=E2=86=92_2.10.0?=
Date: Tue, 16 Aug 2022 15:49:44 +0000
Message-ID: <186922.rc946956708@nixpkgs.nixlore.dev>
In-Reply-To: <186922.rc946765604@nixpkgs.nixlore.dev>
References: <186922@nixpkgs.nixlore.dev> <186922.rc946765604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186922#discussion_r946956708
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

> It will fail implicitly and suggest a different system:

That is not good enough because eval should not fail on other platforms with a syntax error.

> there is no point in having the package depend on all of the

nix is lazy so only the used src will be fetched.
