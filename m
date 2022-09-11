From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Sun, 11 Sep 2022 17:01:19 +0000
Message-ID: <190325.rc967858565@nixpkgs.nixlore.dev>
In-Reply-To: <190325.rc966271813@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev> <190325.rc966271813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#discussion_r967858565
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

> is there a reason to pull the package specifically from the url instead of fetchFromGitHub? It's a bit safer given their project site is down right now (ftp host isn't, but still, not a great sign for reliability).

Aren't release tarballs preferred over repos when available? If it goes down it can be changed later, and for short downtimes there's the cache anyway
