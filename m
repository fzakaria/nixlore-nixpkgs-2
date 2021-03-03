From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: make it compile on arm64
Date: Wed, 03 Mar 2021 00:04:23 +0000
Message-ID: <114893.rc586002599@nixpkgs.nixlore.dev>
In-Reply-To: <114893.patch.4aff0e523a40@nixpkgs.nixlore.dev>
References: <114893@nixpkgs.nixlore.dev> <114893.patch.4aff0e523a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114893#discussion_r586002599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
> @@ -14,6 +14,12 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ xcbuildHook ];
>    buildInputs = [ libiconv ncurses Cocoa ];
>  
> +  preBuild = ''
> +    # Only build for what we care about (also allows arm64)
> +    substituteInPlace pinentry-mac.xcodeproj/project.pbxproj \
> +      --replace "i386 x86_64 ppc" "${stdenv.targetPlatform.darwinArch}"

@siraben is this correct?
