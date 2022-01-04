From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 12:13:45 +0000
Message-ID: <153211.rc778035709@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc777500415@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc777500415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778035709
X-GitHub-Login: roberth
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

This being test code, it isn't quite as critical, but runs the risk of becoming convention. I've changed it to `evalMinimalConfig`.
