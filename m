From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: fix cross-compilation
Date: Wed, 27 Jul 2022 06:10:33 +0000
Message-ID: <182175.rc930654987@nixpkgs.nixlore.dev>
In-Reply-To: <182175.rc925286961@nixpkgs.nixlore.dev>
References: <182175@nixpkgs.nixlore.dev> <182175.rc925286961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182175#discussion_r930654987
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
>      patchShebangs .
>      sed -e "s|systemd_dir = .*|systemd_dir = '$out/lib/systemd/system'|" -i SConscript
>      export TAR=noop
> +    substituteInPlace SConscript --replace "env['CCVERSION']" "env['CC']"

Looks like it is a [bug in SCons](https://github.com/SCons/scons/issues/1723) that is only triggered if you set the `CC` environment variable.  I bet buildroot just makes sure that `${multiarch-name}/bin/` is in the `$PATH`.

Although the bug is closed there is no mention to what fixed it.  I don't think it's actually fixed.  It looks like they imported a mass of bugs from some non-github bug tracking system.

A lot of people are experiencing this when setting the `CC` environment variable:

https://github.com/SCons/scons/issues?q=is%3Aissue+ccversion+is%3Aclosed
