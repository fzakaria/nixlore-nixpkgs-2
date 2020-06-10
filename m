From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Wed, 10 Jun 2020 18:10:29 +0000
Message-ID: <89689.rc438317063@nixpkgs.nixlore.dev>
In-Reply-To: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r438317063
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/default.nix b/pkgs/development/tools/minipro/default.nix
> @@ -0,0 +1,46 @@
> +{stdenv, fetchgit, pkg-config, libusb1}:
> +stdenv.mkDerivation rec {
> +  pname = "minipro";
> +  version = "0.4";
> +
> +  src = fetchgit {

Apologies, missed this earlier. Should be using `fetchFromGitLab` here, this way you can fetch the stable release:
```suggestion
  src = fetchFromGitLab {
    owner = "DavidGriffith";
    repo = "minipro";
    rev = version;
    sha256 = "17k2vanz0xrmvl5sa12jr1n4x5m2s7292qs79mvj40bxbhrcmaci";
  };
```
