From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add throwBool, reason, condition, path
Date: Tue, 29 Mar 2022 13:25:49 +0000
Message-ID: <166151.rc837472944@nixpkgs.nixlore.dev>
In-Reply-To: <166151.patch.ba13d4483c59@nixpkgs.nixlore.dev>
References: <166151@nixpkgs.nixlore.dev> <166151.patch.ba13d4483c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166151#discussion_r837472944
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
> @@ -12,11 +12,12 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
> -    # Pull upstream fix for ncurses-6.3
>      (fetchpatch {
>        name = "ncurses-6.3.patch";
>        url = "https://github.com/jubalh/nudoku/commit/93899a0fd72e04b9f257e5f54af53466106b5959.patch";
>        sha256 = "1h3za0dnx8fk3vshql5mhcici8aw8j0vr7ra81p3r1rii4c479lm";
> +      reason = "${pname}: upstream fix for ncurses-6.3";

`${pname}` should be redundant. Can we use `builtins.addErrorContext` in `mkDerivation`, or isn't the trace already good enough?
