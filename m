From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Sun, 11 Sep 2022 10:42:25 +0000
Message-ID: <190312.rc967803398@nixpkgs.nixlore.dev>
In-Reply-To: <190312.rc967708489@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.rc967708489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r967803398
X-GitHub-Login: posch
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

Can you explain your preference for postPatch?

grep -rC4 -- '-o root' pkgs
shows lots of places with this type of patch. Some use a separate patch file, otherwise it's:
- prePatch (e.g. super, pptp, x2goserver)
- postPatch (datefudge, ipad_charge, pptpd)
- postConfigure (pmount, bsdgames)
- preBuild (crunch, dd_rescue, cron)
- patchPhase (gt5, pal, pam_ccreds)

I can't see a clear winner.

My thought was that prePatch will apply to unmodified sources, while postPatch will have to deal with sources that may have been modified. But since patchPhase is a nop here, prePatch and postPatch are equivalent.
