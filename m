From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/prometheus/exporters: add scaphandre
Date: Tue, 27 Jun 2023 15:47:01 +0000
Message-ID: <239803.rc1243975194@nixpkgs.nixlore.dev>
In-Reply-To: <239803.patch.e11f06a9517b@nixpkgs.nixlore.dev>
References: <239803@nixpkgs.nixlore.dev> <239803.patch.e11f06a9517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239803#discussion_r1243975194
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -1085,6 +1085,22 @@ let
> [...]
>      };
>  
> +    scaphandre = {
> +      exporterConfig = {
> +        enable = true;
> +      };
> +      metricProvider = {
> +        boot.kernelModules = [ "intel_rapl_common" ];

Apparently this option will fail on the CI but it does not fail on my host even if ran in QEMU. I added an assertion to make sure it is added explicitly by the user but it seems scaphandre does not produce any error if it is not "really" probed.
