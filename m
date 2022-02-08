From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ms-dotnettools-csharp: 1.23.15 -> 1.23.16 and add Darwin support
Date: Tue, 08 Feb 2022 02:12:33 +0000
Message-ID: <147965.rc801211351@nixpkgs.nixlore.dev>
In-Reply-To: <147965.patch.6b5cebe20fa7@nixpkgs.nixlore.dev>
References: <147965@nixpkgs.nixlore.dev> <147965.patch.6b5cebe20fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147965#discussion_r801211351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/default.nix b/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/default.nix
> @@ -38,16 +38,22 @@ let
>      rtDepsBinSrcs."${bSrcName}__${stdenv.targetPlatform.system}";
>  
>    omnisharp = rtDepBinSrcByName "OmniSharp";
> -  vsdbg = rtDepBinSrcByName "Debugger";
> +  vsdbgs = [
> +    (rtDepBinSrcByName "Debugger")
> +  ] ++ lib.optionals (stdenv.isDarwin) [
> +  # Include the aarch64-darwin debugger binaries on x86_64-darwin.  Even though OmniSharp will be

```suggestion
  # Include the aarch64-darwin debugger binaries on x86_64-darwin. Even though OmniSharp will be
```
