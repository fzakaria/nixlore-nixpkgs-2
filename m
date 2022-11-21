From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-pve-exporter: Use LoadCredentials to make configFiles readable to DynamicUser
Date: Mon, 21 Nov 2022 19:19:17 +0000
Message-ID: <202087.rc1028435481@nixpkgs.nixlore.dev>
In-Reply-To: <202087.rc1028368062@nixpkgs.nixlore.dev>
References: <202087@nixpkgs.nixlore.dev> <202087.rc1028368062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202087#discussion_r1028435481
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

Thanks for the review. i hope that the changes do fit what your suggestion looked for. 
I had to change the config file then to point to the path instead of the string then. I have retested both scenarios. The only downside on that is that systemd loads now the credential even when its now needed as its world readable in the case that its the empty config.
