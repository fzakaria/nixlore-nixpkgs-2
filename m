From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-pve-exporter: Use LoadCredentials to make configFiles readable to DynamicUser
Date: Tue, 22 Nov 2022 06:59:48 +0000
Message-ID: <202087.rc1028938326@nixpkgs.nixlore.dev>
In-Reply-To: <202087.rc1028368062@nixpkgs.nixlore.dev>
References: <202087@nixpkgs.nixlore.dev> <202087.rc1028368062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202087#discussion_r1028938326
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pve.nix b/nixos/modules/services/monitoring/prometheus/exporters/pve.nix
> @@ -100,6 +100,7 @@ in
>    };
>    serviceOpts = {
>      serviceConfig = {
> +      DynamicUser = cfg.environmentFile == null;

Sure I just tried to point out, that there is now extra work done in the way your requested it, as now systems does copy a world readable file to /run/credentials and make it a secret. :) That was the reason I gated the LoadCredential behind having a non empty config file. Nevertheless the way you suggested it, it's more clear to read and less code. Thanks for the review & approval.
