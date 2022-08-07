From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: remove version parameter
Date: Sun, 07 Aug 2022 09:18:48 +0000
Message-ID: <185004.rc939635412@nixpkgs.nixlore.dev>
In-Reply-To: <185004.patch.65e4d135543d@nixpkgs.nixlore.dev>
References: <185004@nixpkgs.nixlore.dev> <185004.patch.65e4d135543d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185004#discussion_r939635412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -17,22 +17,21 @@ let
> [...]
>              , ... } @ args:
>  
>             # delete hdcp.bin if either: the platform is thought to
>             # not need it or unfreeIncludeHDCPBlob is false
>             let deleteHDCPBlobBeforeBuild = !platformCanUseHDCPBlob || !unfreeIncludeHDCPBlob; in
>  
> -           stdenv.mkDerivation ({
> +           stdenv.mkDerivation (finalAttrs: {

```suggestion
           stdenv.mkDerivation (rec: {
```
