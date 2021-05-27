From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: init partial kubernetes SD config
Date: Thu, 27 May 2021 15:48:55 +0000
Message-ID: <124588.rc640752968@nixpkgs.nixlore.dev>
In-Reply-To: <124588.patch.909a90e2a807@nixpkgs.nixlore.dev>
References: <124588@nixpkgs.nixlore.dev> <124588.patch.909a90e2a807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124588#discussion_r640752968
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus.nix b/nixos/tests/prometheus.nix
> @@ -60,6 +60,13 @@ in import ./make-test-python.nix {
>                }
>              ];
>            }
> +          {
> +            job_name = "kubernetes-sd";
> +            kubernetes_sd_configs = [{
> +              role = "node";
> +              api_server = "http://127.0.0.1:8001";

This is just a smoke test that the configuration is accept by nix, correct? E.g., there's nothing like a k8s cluster running here right?
