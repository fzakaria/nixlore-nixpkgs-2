From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3hires: init at 2020-05-07
Date: Thu, 14 Jan 2021 16:29:23 +0000
Message-ID: <109315.rc557526185@nixpkgs.nixlore.dev>
In-Reply-To: <109315.rc557077138@nixpkgs.nixlore.dev>
References: <109315@nixpkgs.nixlore.dev> <109315.rc557077138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109315#discussion_r557526185
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/content/hires.nix b/pkgs/games/quake3/content/hires.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchzip }:
> +
> +stdenv.mkDerivation {
> +  pname = "quake3hires";
> +  version = "2020-05-07"; # Unknown version, used the date of adding the package.
> +
> +  src = fetchzip {
> +    url = https://ioquake3.org/files/xcsv_hires.zip;

Good point. Apparently they had a security breach and all downloads are broken https://ioquake3.org/ioquake3/a-new-ioquake3-org/

I still have the unpacked version from 2020-05-07 when I actually packaged this.

I can't get the hash to match with the original archive though, not sure what's best to do here.
I guess the options are:
1. Trust that I'm a trustworthy person with no evil intentions and use the source from archive.org, which I uploaded myself and computed the hash of. Also assume that my machine is not compromised and the binary files in the archive are intact
2. Wait until upstream reuploads the zip, download that, put that in archive.org and use the hash of upstream download
