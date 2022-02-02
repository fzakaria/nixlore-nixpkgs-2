From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockutil: new package for darwin
Date: Wed, 02 Feb 2022 17:06:52 +0000
Message-ID: <155052.rc797830397@nixpkgs.nixlore.dev>
In-Reply-To: <155052.rc797288183@nixpkgs.nixlore.dev>
References: <155052@nixpkgs.nixlore.dev> <155052.rc797288183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155052#discussion_r797830397
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchurl, libarchive, p7zip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dockutil";
> +  version = "2.0.5";
> +
> +  src = fetchurl {
> +    url = "https://github.com/kcrawford/dockutil/releases/download/${version}/dockutil-${version}.pkg";

Each github release corresponds to specific tag, which you can specify in `rev` argument to `fetchFromGithub`.
