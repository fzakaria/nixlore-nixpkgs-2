From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Sun, 11 Sep 2022 03:40:04 +0000
Message-ID: <190325.rc967750660@nixpkgs.nixlore.dev>
In-Reply-To: <190325.rc966271813@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev> <190325.rc966271813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#discussion_r967750660
X-GitHub-Login: viraptor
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

The official release is also linked here https://github.com/troglobit/merecat/releases/tag/v2.31

But another question is - is there a reason to pull the package specifically from the url instead of `fetchFromGitHub`? It's a bit safer given their project site is down right now (ftp host isn't, but still, not a great sign for reliability).
