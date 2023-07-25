From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Tue, 25 Jul 2023 21:54:49 +0000
Message-ID: <245440.rc1274157985@nixpkgs.nixlore.dev>
In-Reply-To: <245440.rc1274108990@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.rc1274108990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1274157985
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
> @@ -10,11 +10,11 @@
>  
>  buildPythonPackage rec {
>    pname = "tomlkit";
> -  version = "0.11.6";
> +  version = "0.11.4";

You're absolutely right :)

It turns out that tomlkit 0.11.8 (the latest version) doesn't have this bug either. So doing an upgrade and introducing the tests seems way more appropriate.

The challenge is that tomlkit is now built with poetry and.... poetry also depends on tomlkit.

So I think until we bootstrap poetry itself, we need to keep 0.11.6 as `tomlkit_11_6`, similar to your suggestion.

I'll make those changes. Hopefully I don't mess it up :-)

Thanks for the quick review, btw!
