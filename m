From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metamorphose2: 0.9.0 -> 0.10.0 & revert drop
Date: Thu, 26 May 2022 00:20:32 +0000
Message-ID: <174560.rc882216448@nixpkgs.nixlore.dev>
In-Reply-To: <174560.rc882010034@nixpkgs.nixlore.dev>
References: <174560@nixpkgs.nixlore.dev> <174560.rc882010034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174560#discussion_r882216448
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/metamorphose2/default.nix b/pkgs/applications/misc/metamorphose2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "metamorphose2";
> +  version = "0.10.0beta";
> +
> +  # exif-py vendored via submodule
> +  # mutagen vendored via copy
> +  src = fetchgit {

I didn't have much luck with exif-py (the exifread package). The code uses "from exif import EXIF" while the docs instruct to use "import exifread" so I'm guessing the api was changed which is why it's vendored to a two years old version. It comes with an cli EXIF.py so that probably was the old entry point for both the library functions and the command interface...
Anyhow, I did manage to devendeor mutagen I think. well, it doesn't fail to import at least... Haven't tested if it works though since I have no idea what it supposed to do :D
