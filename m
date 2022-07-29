From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Fri, 29 Jul 2022 14:31:15 +0000
Message-ID: <183385.rc933333786@nixpkgs.nixlore.dev>
In-Reply-To: <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
References: <183385@nixpkgs.nixlore.dev> <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385#discussion_r933333786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix
> @@ -107,46 +104,26 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> -      --replace "libmono-native-compat.dylib" "libmono-native.dylib"
> -  '';
> +  '' + (builtins.concatStringsSep "\n" (map
> +    (bin: ''
> +      chmod +x "${bin}"
> +    '')
> +    vsixInfo.binaries))
> +  + lib.optionalString stdenv.isLinux (builtins.concatStringsSep "\n" (map

```suggestion
  + lib.optionalString stdenv.isLinux (lib.concatStringsSep "\n" (map
```
