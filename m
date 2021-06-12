From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-power: init at 1.1.16
Date: Sat, 12 Jun 2021 17:48:45 +0000
Message-ID: <126656.rc650417287@nixpkgs.nixlore.dev>
In-Reply-To: <126656.patch.04d20258ea89@nixpkgs.nixlore.dev>
References: <126656@nixpkgs.nixlore.dev> <126656.patch.04d20258ea89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126656#discussion_r650417287
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-power/default.nix b/pkgs/os-specific/linux/system76-power/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ dbus libusb1 ];
> +
> +  cargoSha256 = "sha256-YqGr6Qou73gBDgz+S4oNhPQfrv7rkys+xZkgMCQca1M=";
> +
> +  postInstall = ''
> +    install -D -m -0644 data/system76-power.conf $out/etc/dbus-1/system.d/system76-power.conf

What does a negative mode do?  Should this be `-m 0644`?

I wonder if this is getting interpreted as mode 000 and causing these errors in the build log:

    post-installation fixup
    shrinking RPATHs of ELF executables and libraries in /nix/store/6c7l9lpp4yji1gidq5c03lj7sk3apg2f-system76-power-1.1.16-1.1.16
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 203: /nix/store/6c7l9lpp4yji1gidq5c03lj7sk3apg2f-system76-power-1.1.16-1.1.16/etc/dbus-1/system.d/system76-power.conf: Permission denied
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 204: read: : invalid file descriptor specification
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 205: fd: ambiguous redirect
    shrinking /nix/store/6c7l9lpp4yji1gidq5c03lj7sk3apg2f-system76-power-1.1.16-1.1.16/bin/system76-power
    strip is /nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/strip
    stripping (with command strip and flags -S) in /nix/store/6c7l9lpp4yji1gidq5c03lj7sk3apg2f-system76-power-1.1.16-1.1.16/bin 
    patching script interpreter paths in /nix/store/6c7l9lpp4yji1gidq5c03lj7sk3apg2f-system76-power-1.1.16-1.1.16
    checking for references to /build/ in /nix/store/6c7l9lpp4yji1gidq5c03lj7sk3apg2f-system76-power-1.1.16-1.1.16...
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 203: /nix/store/6c7l9lpp4yji1gidq5c03lj7sk3apg2f-system76-power-1.1.16-1.1.16/etc/dbus-1/system.d/system76-power.conf: Permission denied
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 204: read: : invalid file descriptor specification
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 205: fd: ambiguous redirect
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 215: /nix/store/6c7l9lpp4yji1gidq5c03lj7sk3apg2f-system76-power-1.1.16-1.1.16/etc/dbus-1/system.d/system76-power.conf: Permission denied
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 216: read: : invalid file descriptor specification
    /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 217: fd: ambiguous redirect
