From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: fix cross-compilation
Date: Fri, 29 Jul 2022 15:06:16 +0000
Message-ID: <182175.rc933366703@nixpkgs.nixlore.dev>
In-Reply-To: <182175.rc925286961@nixpkgs.nixlore.dev>
References: <182175@nixpkgs.nixlore.dev> <182175.rc925286961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182175#discussion_r933366703
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
>      patchShebangs .
>      sed -e "s|systemd_dir = .*|systemd_dir = '$out/lib/systemd/system'|" -i SConscript
>      export TAR=noop
> +    substituteInPlace SConscript --replace "env['CCVERSION']" "env['CC']"

Correct me if I'm wrong, but isn't the problem here that we trigger a scons bug by setting `$CC`, which means that scons fails to set `$CCVERSION`? IOW, if we had a setupHook in scons that populated `$CCVERSION` then we didn't need to patch gpsd?

Anyway, I don't feel _that_ strongly about it, but it would be nice to either fix it upstream in scons or work around generically in nixpkgs (with scons setupHook).
