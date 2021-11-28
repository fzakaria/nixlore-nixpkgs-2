From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: fix build
Date: Sun, 28 Nov 2021 21:03:48 +0000
Message-ID: <147761.rc757950762@nixpkgs.nixlore.dev>
In-Reply-To: <147761.rc757943444@nixpkgs.nixlore.dev>
References: <147761@nixpkgs.nixlore.dev> <147761.rc757943444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147761#discussion_r757950762
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
> @@ -15,9 +15,14 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./no-suid.patch
>      ./omitLocalstatedirCreation.patch
> +    (fetchpatch {
> +      name = "make-afpstats-python3-compatible.patch"

thanks for catching. perks of adding a name after the build succeeds.
