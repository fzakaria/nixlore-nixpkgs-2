From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vscode: bump some extensions
Date: Sat, 22 Apr 2023 16:57:10 +0000
Message-ID: <227038.rc1174438689@nixpkgs.nixlore.dev>
In-Reply-To: <227038.rc1174436022@nixpkgs.nixlore.dev>
References: <227038@nixpkgs.nixlore.dev> <227038.rc1174436022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227038#discussion_r1174438689
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -821,9 +824,24 @@ let
>          mktplcRef = {
>            name = "phptools-vscode";
>            publisher = "devsense";
> -          version = "1.33.12924";
> -          sha256 = "sha256-ImaGkIe+MTO/utfVh3Giu0+jTSN0mmhgg6LvOod1suE=";
> +          version = "1.33.12980";
> +          sha256 = "sha256-wypPXiykubY33Ve/EMgmbvQe+KYaY70BZsZW77GuqDs=";
> +          arch = "linux-x64";

[The extension](https://marketplace.visualstudio.com/items?itemName=DEVSENSE.phptools-vscode) support many architectures, see 
![image](https://user-images.githubusercontent.com/252042/233796998-dbd9b61c-fd5a-4d1d-94e4-d0e67c4e4498.png)

What I don't understand is the following. If you remove the attribute `arch = "linux-x64";`,  then `buildVscodeMarketplaceExtension` will not download the adequate extension based on the current platform.

How are we supposed to fix that?!
