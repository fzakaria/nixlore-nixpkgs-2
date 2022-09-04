From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-modules: clean up various packages and add tests
Date: Sun, 04 Sep 2022 13:21:07 +0000
Message-ID: <189421.rc962313459@nixpkgs.nixlore.dev>
In-Reply-To: <189421.patch.49e9431c2af1@nixpkgs.nixlore.dev>
References: <189421@nixpkgs.nixlore.dev> <189421.patch.49e9431c2af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189421#discussion_r962313459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -34,6 +29,8 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [
>      libgcrypt
>    ];
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

I couldn't find why we want to set this or what this does. Also doCheck should default to true.
