From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Thu, 31 Aug 2023 22:21:06 +0000
Message-ID: <238392.rc1312340205@nixpkgs.nixlore.dev>
In-Reply-To: <238392.r1605849474@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.r1605849474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1312340205
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/change-zip-date.patch b/pkgs/games/xash3d/change-zip-date.patch
> @@ -0,0 +1,17 @@
> [...]
> +index 6e903ba7..d47f1754 100644
> +--- a/scripts/waifulib/zip.py
> ++++ b/scripts/waifulib/zip.py
> +@@ -25,7 +25,11 @@ class ziparchive(Task.Task):
> + 				arcfile = src.path_from(self.relative_to)
> +
> + 				Logs.debug('%s: %s <- %s as %s', self.__class__.__name__, outfile, infile, arcfile)
> +-				zf.write(infile, arcfile)

you can usually change `ZipFile` initialization to use [`strict_timestamps=False`](https://docs.python.org/3/library/zipfile.html#zipfile.ZipFile) instead
