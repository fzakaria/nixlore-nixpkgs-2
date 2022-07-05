From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoscope: init at unstable-2022-08-01
Date: Tue, 05 Jul 2022 07:58:20 +0000
Message-ID: <180186.rc913499852@nixpkgs.nixlore.dev>
In-Reply-To: <180186.patch.a5a10110be2c@nixpkgs.nixlore.dev>
References: <180186@nixpkgs.nixlore.dev> <180186.patch.a5a10110be2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180186#discussion_r913499852
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoscope/default.nix b/pkgs/development/tools/protoscope/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  rev = "aed2b19b38635bae50b4c1583223c2b316fec329";
> +
> +  src = fetchFromGitHub {
> +    owner = "protocolbuffers";
> +    repo = "protoscope";
> +    inherit rev;
> +    sha256 = "sha256-nGVM1v7bqv/14wcyEtBs0EZ6jcz4ODwEGn/dBSt0nh8=";
> +  };

`rev` can be put inside `fetchFromGitHub` instead of `mkDerivation` as the build process doesn't requires it.
