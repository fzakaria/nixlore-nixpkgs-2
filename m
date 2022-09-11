From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Sun, 11 Sep 2022 14:50:05 +0000
Message-ID: <190312.rc967840963@nixpkgs.nixlore.dev>
In-Reply-To: <190312.rc967708489@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.rc967708489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r967840963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hostname-debian/default.nix b/pkgs/tools/networking/hostname-debian/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "3.23";
> +
> +  src = fetchurl {
> +    url = "https://deb.debian.org/debian/pool/main/h/hostname/hostname_${version}.tar.gz";
> +    sha256 = "sha256-vG0ZVLIoSYaf+LKmAuOfCLFwL2htS1jdeSfN61tIdu8=";
> +  };
> +
> +  prePatch = ''

If there is a patch that touches the surrounding lines then it wouldn't apply any longer and it is not my personal preference but a general rule.

> patchPhase (gt5, pal, pam_ccreds)

That is completely wrong and breaks patches.

preBuild, postConfigure and can be used for files which do not exist in postPatch and prePatch should only be used to fix encoding issues or bring files into place.

> I can't see a clear winner.

You're methodology is not very good since it also accounts for old packages that are not up to date with current standards.
