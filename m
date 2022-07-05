From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 1.9.1 -> 1.11.0
Date: Tue, 05 Jul 2022 09:22:46 +0000
Message-ID: <178513.rc913581414@nixpkgs.nixlore.dev>
In-Reply-To: <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
References: <178513@nixpkgs.nixlore.dev> <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178513#discussion_r913581414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/cpptools/default.nix
> @@ -85,27 +67,26 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
> -    # Patching  cpptools and cpptools-srv
> -    elfInterpreter="$(cat $NIX_CC/nix-support/dynamic-linker)"
> -    patchelf --set-interpreter "$elfInterpreter" ./bin/cpptools
> -    patchelf --set-interpreter "$elfInterpreter" ./bin/cpptools-srv
> -    chmod a+x ./bin/cpptools{-srv,}
> +    # Patching binaries
> +    chmod a+x ./bin/cpptools ./bin/cpptools-srv ./bin/cpptools-wordexp
> +    chmod a+x ./debugAdapters/bin/OpenDebugAD7

```suggestion
    chmod +x bin/cpptools bin/cpptools-srv bin/cpptools-wordexp debugAdapters/bin/OpenDebugAD7
```
