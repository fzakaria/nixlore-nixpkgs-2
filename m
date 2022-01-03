From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Mon, 03 Jan 2022 14:14:24 +0000
Message-ID: <153211.rc777500415@nixpkgs.nixlore.dev>
In-Reply-To: <153211.patch.d3f956aba324@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.patch.d3f956aba324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r777500415
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -19,6 +19,9 @@ let
>    handleTestOn = systems: path: args:
>      if elem system systems then handleTest path args
>      else {};
> +
> +  nixosLib = import ../lib {};
> +  evalModule = module: nixosLib.evalModules { modules = [ module ]; };

Oh boy, don't we have a better name? It's the whole `option` vs `options` all over again
