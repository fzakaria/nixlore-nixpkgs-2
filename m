From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel2200BGFirmware: less fixed-output derivation
Date: Sun, 15 Aug 2021 10:03:24 +0000
Message-ID: <134115.rc689064223@nixpkgs.nixlore.dev>
In-Reply-To: <134115.patch.9eaf3c4c661b@nixpkgs.nixlore.dev>
References: <134115@nixpkgs.nixlore.dev> <134115.patch.9eaf3c4c661b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134115#discussion_r689064223
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/intel2200BGFirmware/default.nix b/pkgs/os-specific/linux/firmware/intel2200BGFirmware/default.nix
> @@ -1,18 +1,28 @@
> [...]
> +    url = "https://src.fedoraproject.org/repo/pkgs/ipw2200-firmware/ipw2200-fw-${version}.tgz/eaba788643c7cc7483dd67ace70f6e99/ipw2200-fw-${version}.tgz";
> +    hash = "sha256-xoGMEcGMwDDVX/g/ZLK62P7vSF53QvhPlKYdgRpiWL0=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/firmware

This line should be unnecessary due to `install -D`.
