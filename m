From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Mon, 11 Jan 2021 22:19:33 +0000
Message-ID: <107182.rc555376685@nixpkgs.nixlore.dev>
In-Reply-To: <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r555376685
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/generic.nix b/pkgs/development/libraries/bashup-events/generic.nix
> @@ -0,0 +1,90 @@
> [...]
> +resholvePackage rec {
> +  # bashup.events doesn't version yet but it has two variants with
> +  # differing features/performance characteristics:
> +  # - branch master: a variant for bash 3.2+
> +  # - branch bash44: a variant for bash 4.4+
> +  pname = "bashup-events${variant}";
> +  # should be unstable-YYYY-MM-DD
> +  inherit version;

versions should start with a number always. Typically ISO date + git short rev. Otherwise it's not idempotent with `builtins.parseDrvName`.
```
nix-repl> builtins.parseDrvName "bashup-events-unstable-2020-0
1-01"epl> builtins.parseDrvName "bashup-events-unstable-2020-01- 
{ name = "bashup-events-unstable"; version = "2020-01-01"; }
```
