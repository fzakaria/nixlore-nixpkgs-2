From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionals
Date: Wed, 15 Feb 2023 02:51:53 +0000
Message-ID: <216360.rc1106593157@nixpkgs.nixlore.dev>
In-Reply-To: <216360.patch.bc3d5934d7f2@nixpkgs.nixlore.dev>
References: <216360@nixpkgs.nixlore.dev> <216360.patch.bc3d5934d7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216360#discussion_r1106593157
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
> @@ -41,12 +41,9 @@ let
>      ++ (builtins.map unwrapped.python.pkgs.toPythonModule extraPackages)
>      ++ lib.flatten (lib.mapAttrsToList (
>        feat: info: (
> -        if unwrapped.hasFeature feat then
> -          (if builtins.hasAttr "pythonRuntime" info then info.pythonRuntime else [])
> -        else
> -          []
> +        lib.optionals ((unwrapped.hasFeature feat) && (builtins.hasAttr "pythonRuntime" info)) info.pythonRuntime

Unnecessary parens
