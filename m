From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: add 'wrapGAppsHook' to fix FileChooser error (see also: https://github.com/NixOS/nixpkgs/issues/111368)
Date: Thu, 07 Oct 2021 21:44:30 +0000
Message-ID: <140470.rc724555112@nixpkgs.nixlore.dev>
In-Reply-To: <140470.patch.0ec778611d3d@nixpkgs.nixlore.dev>
References: <140470@nixpkgs.nixlore.dev> <140470.patch.0ec778611d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140470#discussion_r724555112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -116,7 +118,9 @@ stdenv.mkDerivation rec {
>    ++ optional (stdenv.isDarwin && withKeePassTouchID)
>      darwin.apple_sdk.frameworks.LocalAuthentication;
>  
> -  preFixup = optionalString stdenv.isDarwin ''
> +  preFixup = ''
> +    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")

I am not sure if this is enough.
