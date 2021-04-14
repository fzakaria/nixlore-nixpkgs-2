From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wayland: init at 0.2
Date: Wed, 14 Apr 2021 18:58:14 +0000
Message-ID: <119429.rc613512036@nixpkgs.nixlore.dev>
In-Reply-To: <119429.rc613457637@nixpkgs.nixlore.dev>
References: <119429@nixpkgs.nixlore.dev> <119429.rc613457637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119429#discussion_r613512036
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wayland/default.nix b/pkgs/development/ocaml-modules/wayland/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "wayland";
> +  version = "0.2";
> +
> +  useDune2 = true;
> +
> +  src = fetchurl {

Iirc they often have `%%VERSION%%` strings everywhere which get substituted by the release tooling and similar stuff, so yea kinda weird.

Also opam uses these tarballs and I always copy the hash from there. That opam is using those archives is kind of good as it doesn't support post unpack hashing afaik.
