From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Fri, 09 Sep 2022 06:19:15 +0000
Message-ID: <190325.rc966663413@nixpkgs.nixlore.dev>
In-Reply-To: <190325.rc966271813@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev> <190325.rc966271813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#discussion_r966663413
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/merecat/default.nix b/pkgs/servers/http/merecat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "merecat";
> +  version = "2.31";
> +
> +  src = fetchzip {
> +    url = "ftp://ftp.troglobit.com/merecat/merecat-${version}.tar.xz";

It's only way faster in relative terms (and excluding build time). In absolute terms it's only a few seconds more. I prefer to use the release tarball linked on the homepage since it's more likely to be stable, but will change it if those few seconds are an actual concern or if another maintainer weighs in
