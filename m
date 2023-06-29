From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: Fix python script pathname error
Date: Thu, 29 Jun 2023 06:48:31 +0000
Message-ID: <240445.rc1246185674@nixpkgs.nixlore.dev>
In-Reply-To: <240445.patch.ca7381d5e279@nixpkgs.nixlore.dev>
References: <240445@nixpkgs.nixlore.dev> <240445.patch.ca7381d5e279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240445#discussion_r1246185674
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
> @@ -106,7 +106,9 @@ in stdenv.mkDerivation {
>  
>      mkdir -p $ext/{adapter,formatters}
>      mv -t $ext vsix-extracted/extension/*
> -    cp -t $ext/adapter ${adapter}/{bin,lib}/* ../adapter/*.py
> +    cp -t $ext/adapter ${adapter}/{bin,lib}/*
> +    cp -r ../adapter/scripts $ext/adapter
> +    rm $ext/adapter/CMakeLists.txt

This file does not seem to exist.
https://github.com/NixOS/nixpkgs/pull/240445/checks?check_run_id=14641969218
