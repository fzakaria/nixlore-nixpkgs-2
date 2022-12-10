From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: 6.26.08 -> 6.26.10; add xrootd support and workaround
Date: Sat, 10 Dec 2022 13:39:05 +0000
Message-ID: <205394.rc1045086873@nixpkgs.nixlore.dev>
In-Reply-To: <205394.patch.682eac0d2222@nixpkgs.nixlore.dev>
References: <205394@nixpkgs.nixlore.dev> <205394.patch.682eac0d2222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205394#discussion_r1045086873
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
> @@ -16,9 +24,15 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ root_py ]
> -    ++ lib.optional withPython python;
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = [
> +    nlohmann_json # Needed since root 6.26.10

Move to `root.propagatedBuildInputs`?
