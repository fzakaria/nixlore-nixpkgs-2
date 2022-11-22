From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-pve-exporter: Use LoadCredentials to make configFiles readable to DynamicUser
Date: Tue, 22 Nov 2022 06:34:33 +0000
Message-ID: <202087.rc1028918865@nixpkgs.nixlore.dev>
In-Reply-To: <202087.rc1028368062@nixpkgs.nixlore.dev>
References: <202087@nixpkgs.nixlore.dev> <202087.rc1028368062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202087#discussion_r1028918865
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pve.nix b/nixos/modules/services/monitoring/prometheus/exporters/pve.nix
> @@ -100,6 +100,7 @@ in
>    };
>    serviceOpts = {
>      serviceConfig = {
> +      DynamicUser = cfg.environmentFile == null;

TBH, it's fine if the empty config file is world readable since, unfortunately, the exporter requires a config file to be provided, even if it's empty.
