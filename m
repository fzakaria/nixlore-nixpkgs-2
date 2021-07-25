From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Sun, 25 Jul 2021 14:44:04 +0000
Message-ID: <127389.rc676156833@nixpkgs.nixlore.dev>
In-Reply-To: <127389.patch.dfb61172152f@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev> <127389.patch.dfb61172152f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#discussion_r676156833
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/ksystemstats.nix b/pkgs/desktops/plasma-5/ksystemstats.nix
> @@ -0,0 +1,11 @@
> +{ mkDerivation, lib
> +, extra-cmake-modules
> +, libksysguard, libnl, lm_sensors, networkmanager-qt
> +}:
> +
> +mkDerivation {
> +  name = "ksystemstats";
> +  NIX_CFLAGS_COMPILE = [ "-I${libksysguard.bin}/share" ];

Just a bit of future-proofing:

```suggestion
  NIX_CFLAGS_COMPILE = [ "-I${lib.getBin libksysguard}/share" ];
```
