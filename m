From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-cpufreq: init module
Date: Tue, 12 Jan 2021 01:40:31 +0000
Message-ID: <109065.rc555455919@nixpkgs.nixlore.dev>
In-Reply-To: <109065.patch.30b4f71c1511@nixpkgs.nixlore.dev>
References: <109065@nixpkgs.nixlore.dev> <109065.patch.30b4f71c1511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109065#discussion_r555455919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-cpufreq.nix b/nixos/modules/services/hardware/auto-cpufreq.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "root";
> +        ExecStart = "${pkgs.auto-cpufreq}/bin/auto-cpufreq --daemon";
> +        StandardOutput = "append:/var/log/auto-cpufreq.log";
> +      };
> +      unitConfig.ConditionPathExists = "/var/log/auto-cpufreq.log";

Could we easily log to journal?
