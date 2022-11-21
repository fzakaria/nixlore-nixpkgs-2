From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-pve-exporter: Use LoadCredentials to make configFiles readable to DynamicUser
Date: Mon, 21 Nov 2022 17:57:26 +0000
Message-ID: <202087.rc1028368062@nixpkgs.nixlore.dev>
In-Reply-To: <202087.patch.5ed08d83f71a@nixpkgs.nixlore.dev>
References: <202087@nixpkgs.nixlore.dev> <202087.patch.5ed08d83f71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202087#discussion_r1028368062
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

See suggestion on line 117.
```suggestion
      DynamicUser = cfg.environmentFile == null;
      LoadCredential="configFile:${cfg.configFile}";
```
