From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytensor: 2.11.3 -> 2.17.1
Date: Tue, 03 Oct 2023 18:25:27 +0000
Message-ID: <255882.rc1344543596@nixpkgs.nixlore.dev>
In-Reply-To: <255882.rc1343292916@nixpkgs.nixlore.dev>
References: <255882@nixpkgs.nixlore.dev> <255882.rc1343292916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255882#discussion_r1344543596
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
> @@ -16,21 +16,22 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pymc-devs";
> -    repo = pname;
> +    repo = "pytensor";
>      rev = "refs/tags/rel-${version}";
> -    hash = "sha256-4GDur8S19i8pZkywKHZUelmd2e0jZmC5HzF7o2esDl4=";
> +    hash = "";

It looks like the tests check for tensorflow-probability and skip if it's not installed, so I'd be fine removing `tf*` as dependencies if this actually works, otherwise disabling those tests.
