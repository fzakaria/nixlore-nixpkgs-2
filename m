From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: add 'wrapGAppsHook' to fix FileChooser error (see also: https://github.com/NixOS/nixpkgs/issues/111368)
Date: Mon, 04 Oct 2021 14:15:26 +0000
Message-ID: <140470.rc721408165@nixpkgs.nixlore.dev>
In-Reply-To: <140470.patch.0ec778611d3d@nixpkgs.nixlore.dev>
References: <140470@nixpkgs.nixlore.dev> <140470.patch.0ec778611d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140470#discussion_r721408165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
>      runHook postCheck
>    '';
>  
> -  nativeBuildInputs = [ asciidoctor cmake wrapQtAppsHook qttools pkg-config ];
> +  nativeBuildInputs = [ asciidoctor cmake wrapGAppsHook wrapQtAppsHook qttools pkg-config ];

This double wraps the binary if I am not mistaken. Please add the wrapper arguments to wrapperArgs.
