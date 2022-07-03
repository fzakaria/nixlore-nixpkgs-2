From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourou: init at 0.7.2
Date: Sun, 03 Jul 2022 17:11:27 +0000
Message-ID: <179678.rc912513948@nixpkgs.nixlore.dev>
In-Reply-To: <179678.patch.b774a842d490@nixpkgs.nixlore.dev>
References: <179678@nixpkgs.nixlore.dev> <179678.patch.b774a842d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179678#discussion_r912513948
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gourou/default.nix b/pkgs/development/libraries/gourou/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "git://soutade.fr/libgourou";
> +    rev = "v${version}";
> +    sha256 = "sha256-jvvfrCuRggSPk7p/WtEaKRV7kILuZjUB1KEgaE4LStc=";
> +  };
> +
> +  postUnpack = ''

I know I said post unpack, but I meant post unpack phase for any phase post unpack, not necessary the `postUnpack` phase.

Actually this looks more like to be a `postPatch` or `preBuild` phases, instead of `postUnpack` (since this isn't unpacking anything).
