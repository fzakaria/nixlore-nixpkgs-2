From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb: 1.8.1 -> 1.9.1; use `buildNpmPackage`
Date: Mon, 22 May 2023 01:07:07 +0000
Message-ID: <233133.rc1199864270@nixpkgs.nixlore.dev>
In-Reply-To: <233133.rc1199781879@nixpkgs.nixlore.dev>
References: <233133@nixpkgs.nixlore.dev> <233133.rc1199781879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233133#discussion_r1199864270
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
> @@ -62,8 +79,14 @@ in stdenv.mkDerivation {
>  
>    patches = [ ./cmake-build-extension-only.patch ];
>  
> +  postPatch = ''
> +    # temporary patch for forgotten version updates
> +    substituteInPlace CMakeLists.txt \
> +      --replace "1.9.0" $version

Thanks!
