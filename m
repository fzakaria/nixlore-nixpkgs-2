From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enigma: init at 1.21
Date: Mon, 11 Jan 2021 00:36:35 +0000
Message-ID: <108902.rc554647938@nixpkgs.nixlore.dev>
In-Reply-To: <108902.rc554611727@nixpkgs.nixlore.dev>
References: <108902@nixpkgs.nixlore.dev> <108902.rc554611727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108902#discussion_r554647938
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/enigma/default.nix b/pkgs/games/enigma/default.nix
> @@ -1,20 +1,20 @@
> [...]
>    pname = "enigma";
> -  version = "1.21";
> +  version = "1.30-alpha";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/enigma-game/enigma-${version}.tar.gz";
> -    sha256 = "d872cf067d8eb560d3bb1cb17245814bc56ac3953ae1f12e2229c8eb6f82ce01";
> +    url = "https://github.com/Enigma-Game/Enigma/releases/download/${version}/${pname}-${version}.tar.gz";

Note that we're fetching a release tarball, not a repository snapshot. (The repository snapshot is lacking some docfiles, if I remember correctly.) Does fetchFromGitHub work with release tarballs?
