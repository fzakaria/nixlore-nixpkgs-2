From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: fix unpack on darwin
Date: Fri, 13 Nov 2020 09:02:20 +0000
Message-ID: <103651.rc522814574@nixpkgs.nixlore.dev>
In-Reply-To: <103651.patch.9362cdb9a0f4@nixpkgs.nixlore.dev>
References: <103651@nixpkgs.nixlore.dev> <103651.patch.9362cdb9a0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103651#discussion_r522814574
X-GitHub-Login: sikmir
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

What about `sourceRoot="${appName}.app";` instead of setSourceRoot?
