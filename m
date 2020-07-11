From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redo-c: Init at 0.2
Date: Sat, 11 Jul 2020 20:11:41 +0000
Message-ID: <92815.rc453230349@nixpkgs.nixlore.dev>
In-Reply-To: <92815.rc452797948@nixpkgs.nixlore.dev>
References: <92815@nixpkgs.nixlore.dev> <92815.rc452797948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92815#discussion_r453230349
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/redo-c/default.nix b/pkgs/development/tools/build-managers/redo-c/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "leahneukirchen";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "11wc2sgw1ssdm83cjdc6ndnp1bv5mzhbw7njw47mk7ri1ic1x51b";
> +  };
> +
> +  postPatch = ''

Setting the stdenv phases will break the override capability of mkDerivation. Keeping the commands in the Makefile fits the common way building a C package best.
