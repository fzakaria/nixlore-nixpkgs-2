From: "eljojo" <eljojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump Roon-Server to latest version and fix bug
Date: Sat, 11 Jul 2020 16:53:43 +0000
Message-ID: <92945.rc453213239@nixpkgs.nixlore.dev>
In-Reply-To: <92945.patch.215210417ad8@nixpkgs.nixlore.dev>
References: <92945@nixpkgs.nixlore.dev> <92945.patch.215210417ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92945#discussion_r453213239
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
>      sed -i '/ln -sf/ d' Server/RoonServer
>      mkdir -p $out/opt
>      mv * $out/opt
> +    ln -s ${zlib}/lib/libz.so.1.2.11 $out/opt/RoonMono/lib/libz.so.1

Roon will complain the following without this line:

`Mono: DllImport error loading library ‘/nix/store/bs5jd82aa11ny2dp97aj1xgjp1bqq7c0-roon-server/opt/RoonMono/lib/libMonoPosixHelper.so’: ‘libz.so.1: cannot open shared object file: No such file or directory’.`
