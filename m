From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.chenglou92.rescript-vscode: init at 1.1.3
Date: Mon, 11 Oct 2021 12:48:36 +0000
Message-ID: <140433.rc726087069@nixpkgs.nixlore.dev>
In-Reply-To: <140433.patch.dae098f47299@nixpkgs.nixlore.dev>
References: <140433@nixpkgs.nixlore.dev> <140433.patch.dae098f47299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140433#discussion_r726087069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rescript/default.nix b/pkgs/misc/vscode-extensions/rescript/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, vscode-utils, callPackage }:
> +let
> +  rescript-editor-analysis = (callPackage ./rescript-editor-analysis.nix { });
> +  arch =
> +    if stdenv.isLinux then "linux"
> +    else if stdenv.isDarwin then "darwin"
> +    else throw "Only Linux and Darwin are supported.";

```suggestion
  arch =
    if stdenv.isLinux then "linux"
    else if stdenv.isDarwin then "darwin"
    else throw "Unsupported platform";
```
FYI vscode does not support any other platform
