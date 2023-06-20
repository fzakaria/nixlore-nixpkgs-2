From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl-vpnkit: init at 0.4.1
Date: Tue, 20 Jun 2023 13:34:27 +0000
Message-ID: <238702.rc1235278383@nixpkgs.nixlore.dev>
In-Reply-To: <238702.patch.d08ce39c7470@nixpkgs.nixlore.dev>
References: <238702@nixpkgs.nixlore.dev> <238702.patch.d08ce39c7470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238702#discussion_r1235278383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wsl-vpnkit/default.nix b/pkgs/tools/networking/wsl-vpnkit/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, iputils
> +, wget
> +}:
> +
> +let
> +  version = "0.4.1";
> +  gvproxyCross = gvproxy.overrideAttrs (_: {
> +    buildPhase = "make cross qemu-wrapper vm";

Is this a common usecase? If so maybe an option or a top-level attr would be a good idea?
