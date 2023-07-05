From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl-vpnkit: init at 0.4.1
Date: Wed, 05 Jul 2023 23:03:40 +0000
Message-ID: <238702.rc1253738207@nixpkgs.nixlore.dev>
In-Reply-To: <238702.rc1235278383@nixpkgs.nixlore.dev>
References: <238702@nixpkgs.nixlore.dev> <238702.rc1235278383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238702#discussion_r1253738207
X-GitHub-Login: terlar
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

I updated the PR to only build the gvproxy command for windows inside the `buildPhase`. And then I pick the gvforwarder (vm) from the gvproxy package directly.

Do you think it still makes sense to try to merge that into the main package?
