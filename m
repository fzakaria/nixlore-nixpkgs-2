From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotube
Date: Sat, 06 Jan 2024 10:38:00 +0000
Message-ID: <200120.c1879633162@nixpkgs.nixlore.dev>
In-Reply-To: <200120@nixpkgs.nixlore.dev>
References: <200120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200120#issuecomment-1879633162
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also attempted to package this with the recently merged modification to `buildFlutterApplication`, which now reads the pubspec from a converted pubspec.lock.json file

This is how far I've got:
https://github.com/TomaSajt/nixpkgs/blob/spotube/pkgs/by-name/sp/spotube/package.nix

I got one of the upstream issues solved by manually downloading [a tarball dependency](https://github.com/media-kit/media-kit/blob/main/libs/linux/media_kit_libs_linux/linux/CMakeLists.txt) to a specific directory.

Sadly, I couldn't patch the next one, because that wastrying to  [download a file](https://github.com/KRTirtho/metadata_god/blob/main/packages/metadata_god/linux/CMakeLists.txt) into the efemeral directory of flutter, and it said that it wasn't a writable location (not that it could download anything)
I tried to pre-create the directory, but it didn't seem to change anything

this dependency is published by the same GitHub user as spotube, maybe we could open an issue there related to this...
