From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: Add an updateScript
Date: Mon, 30 Nov 2020 12:43:28 +0000
Message-ID: <105166.rc532569028@nixpkgs.nixlore.dev>
In-Reply-To: <105166.patch.8a20b502c870@nixpkgs.nixlore.dev>
References: <105166@nixpkgs.nixlore.dev> <105166.patch.8a20b502c870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105166#discussion_r532569028
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plex/raw.nix b/pkgs/servers/plex/raw.nix
> @@ -14,10 +18,10 @@ stdenv.mkDerivation rec {
> [...]
>    src = if stdenv.hostPlatform.system == "aarch64-linux" then fetchurl {
>      url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_arm64.deb";
> -    sha256 = "18zj4baa085gbgc0y5gx7gnwzl131xyk34m5xcipfvfb434y98cp";
> +    sha1 = "nf3lz59hkmjwmv74464ss8pvjyj1p1l4";
>    } else fetchurl {
>      url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_amd64.deb";
> -    sha256 = "01rq2q6avjsvnns7jsd2a9vnmd4584fwdkp833gjgrrrqkf6h45y";
> +    sha1 = "vr78jayyrzqn7glwr9a9k3hkzldhlr82";

Since `sha1` has known vulnerabilities I would also prefer sha256 here.
