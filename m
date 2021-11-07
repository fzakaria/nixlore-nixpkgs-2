From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: remove wine dependency
Date: Sun, 07 Nov 2021 00:01:58 +0000
Message-ID: <144881.rc744182100@nixpkgs.nixlore.dev>
In-Reply-To: <144881.rc744165880@nixpkgs.nixlore.dev>
References: <144881@nixpkgs.nixlore.dev> <144881.rc744165880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144881#discussion_r744182100
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/winetricks.nix b/pkgs/misc/emulators/wine/winetricks.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    # coreutils is for sha1sum
>    pathAdd = lib.concatMapStringsSep ":" (x: x + "/bin")
>      (lib.filter (x: x != null)

Good point, have changed to `lib.makeBinPath`.
