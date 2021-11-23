From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwbasic: init at 3.20
Date: Tue, 23 Nov 2021 00:36:07 +0000
Message-ID: <146963.rc754733454@nixpkgs.nixlore.dev>
In-Reply-To: <146963.patch.fd5df16c244d@nixpkgs.nixlore.dev>
References: <146963@nixpkgs.nixlore.dev> <146963.patch.fd5df16c244d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146963#discussion_r754733454
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bwbasic/default.nix b/pkgs/development/interpreters/bwbasic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "bwbasic";
> +  version = "3.20";
> +
> +  src = fetchzip {
> +    url = "mirror://sourceforge/project/bwbasic/bwbasic/version%203.20/bwbasic-3.20.zip";
> +    extension = "zip";

The ".zip" extension is now detectable from url.

Also, you don't need to use `fetchzip`, you can use `fetchurl` and put `unzip` in `nativeBuildInputs`. The benefit of using fetchurl over fetchzip is that the https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/copy-tarballs.pl supports backing up those files to tarballs.nixos.org.
