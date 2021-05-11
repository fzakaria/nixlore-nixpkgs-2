From: "jesec" <jesec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: init at 0.9.8-r11
Date: Tue, 11 May 2021 03:51:40 +0000
Message-ID: <121058.rc629827143@nixpkgs.nixlore.dev>
In-Reply-To: <121058.patch.0c6b4f2c75e5@nixpkgs.nixlore.dev>
References: <121058@nixpkgs.nixlore.dev> <121058.patch.0c6b4f2c75e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121058#discussion_r629827143
X-GitHub-Login: jesec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix b/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    substituteInPlace src/main.cc \
> +      --replace "/etc/rtorrent/rtorrent.rc" "${placeholder "out"}/etc/rtorrent/rtorrent.rc"
> +  '';
> +
> +  postFixup = ''
> +    mkdir -p $out/etc/rtorrent
> +    cp $src/doc/rtorrent.rc $out/etc/rtorrent/rtorrent.rc
> +    wrapProgram $out/bin/rtorrent --set RTORRENT_CA_BUNDLE ${cacert}/etc/ssl/certs/ca-bundle.crt

You can simply disable `USE_RUNTIME_CA_DETECTION` in `cmakeFlags`, as you link against `libcurl` from the system. 

Presumptively the `libcurl` already set the appropriate path to the CA bundle.
