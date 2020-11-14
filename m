From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: fix unpack on darwin
Date: Sat, 14 Nov 2020 02:57:28 +0000
Message-ID: <103651.rc523365899@nixpkgs.nixlore.dev>
In-Reply-To: <103651.rc522814574@nixpkgs.nixlore.dev>
References: <103651@nixpkgs.nixlore.dev> <103651.rc522814574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103651#discussion_r523365899
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/darwin.nix b/pkgs/applications/audio/musescore/darwin.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>    pname = "musescore-darwin";
>    version = concatStringsSep "." versionComponents;
>  
> +  # The disk image contains the .app and a symlink to /Applications.
> +  setSourceRoot = ''
> +    sourceRoot=$(echo *.app)

Either seems fine me.
