From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 20:18:30 +0000
Message-ID: <170346.rc860210761@nixpkgs.nixlore.dev>
In-Reply-To: <170346.patch.860f4f4d74fe@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.patch.860f4f4d74fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r860210761
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -61,6 +61,16 @@ in rec {
>        };
>      } ./flit-build-hook.sh) {};
>  
> +  fixPythonDepsHook = callPackage ({ requirements-parser }:

I don't think we care, but this will definitively not work in Python 2.

Should I limit Python 2 usage with `disabledIf (!isPy3k)` like the `venvShellHook`?
