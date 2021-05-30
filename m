From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara: 4.0.5 -> 4.1.1
Date: Sun, 30 May 2021 01:51:27 +0000
Message-ID: <124892.rc642005333@nixpkgs.nixlore.dev>
In-Reply-To: <124892.patch.8cda1cc59e7c@nixpkgs.nixlore.dev>
References: <124892@nixpkgs.nixlore.dev> <124892.patch.8cda1cc59e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124892#discussion_r642005333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
> @@ -34,28 +35,18 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # If static builds are disabled, `make all-am` will fail to find libyara.a and
> -  # cause a build failure. It appears that somewhere between yara 4.0.1 and
> -  # 4.0.5, linking the yara binaries dynamically against libyara.so was broken.
> -  #
> -  # This was already fixed in yara master. Backport the patch to yara 4.0.5.
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
