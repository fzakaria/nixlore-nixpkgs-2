From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Sun, 28 Jun 2020 10:53:09 +0000
Message-ID: <91403.rc446634956@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r446634956
X-GitHub-Login: medusalix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

> Yeah, moving it to libexecdir is a good idea.

I wonder why I didn't notice that the first time I read the docs. It makes things *so much* easier.
I recommend people to run `make uninstall` for every update they do (before installing the new version), so if they stick to that it will cause absolutely no problems for them. Users that didn't read the README might wonder why they're no longer running the newest version even after running `make install`, so I hope they'll see the pinned issue.

@jtojnar I'm still wondering about the `rootprefix` you suggested above. On my Debian system (sid/unstable) there's a symlink from `/lib` to `/usr/lib`, wouldn't that make a `rootprefix` option redundant? Debian [packaging](https://salsa.debian.org/systemd-team/systemd/-/blob/debian/master/debian/rules) for `systemd` also doesn't seem to specify the `rootprefix` value.
