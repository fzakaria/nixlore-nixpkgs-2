From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli: fix build
Date: Sat, 26 Aug 2023 21:58:32 +0000
Message-ID: <251560.rc1306570172@nixpkgs.nixlore.dev>
In-Reply-To: <251560@nixpkgs.nixlore.dev>
References: <251560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251560#discussion_r1306570172
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
> @@ -5,6 +5,7 @@
>  , azure-common
>  , azure-mgmt-core
>  , isodate
> +, msrest

I'm wondering where `msrest` is coming from as there is no mentioning in [`setup.py`](https://github.com/Azure/azure-sdk-for-python/blob/main/sdk/appcontainers/azure-mgmt-appcontainers/setup.py#L76-L80) for 3.0.0. Also, 3.0.0 seems to build on [Hydra](https://hydra.nixos.org/eval/1798815?filter=azure-mgmt-appcontainers&compare=1798809&full=).

I guess that the overrides in `pkgs/tools/admin/azure-cli/python-packages.nix` should be adjusted. E.g., `azure-mgmt-appcontainers-2.0.0` need `msrest`.
