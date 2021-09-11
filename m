From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 11 Sep 2021 10:44:31 +0000
Message-ID: <136489.rc706596874@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r706596874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/fetch-nimble/default.nix b/pkgs/development/nim-packages/fetch-nimble/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  { pname, version, hash ? lib.fakeHash,
> +
> +  meta ? { }, passthru ? { }, preferLocalBuild ? true }:
> +  stdenv.mkDerivation {
> +    inherit version meta passthru preferLocalBuild;
> +    pname = pname + "-src";
> +    pkgname = pname;
> +    builder = ./builder.sh;

This should use the standard phases.
