From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsd: patch dependent packages to be compatible with version in nixpkgs
Date: Tue, 05 Oct 2021 23:24:46 +0000
Message-ID: <140523.rc722776377@nixpkgs.nixlore.dev>
In-Reply-To: <140523.rc722244310@nixpkgs.nixlore.dev>
References: <140523@nixpkgs.nixlore.dev> <140523.rc722244310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140523#discussion_r722776377
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foxtrotgps/default.nix b/pkgs/applications/misc/foxtrotgps/default.nix
> @@ -43,6 +43,11 @@ in stdenv.mkDerivation rec {
>    chmod -R u+w $sourceRoot/doc/screenshots
>    '';
>  
> +  # Remove when foxtrotgps supports gpsd 3.23.1
> +  prePatch = ''

Changed patching strategy entirely for marble (fetching from upstream git), and changed the foxtrotgps one to postPatch.
