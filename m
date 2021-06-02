From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: enable appindicator tray icon support
Date: Wed, 02 Jun 2021 19:11:36 +0000
Message-ID: <125276.rc644250999@nixpkgs.nixlore.dev>
In-Reply-To: <125276.patch.de7986d7afd9@nixpkgs.nixlore.dev>
References: <125276@nixpkgs.nixlore.dev> <125276.patch.de7986d7afd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125276#discussion_r644250999
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      gappsWrapperArgs+=(--prefix PATH : "${coreutils}/bin:${gawk}/bin:${xdg-utils}/bin")
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${libappindicator-gtk3}/lib")

Would this work if this was added to `runtimeDependencies` instead? Pulseaudio and udev use that mechanism already.
