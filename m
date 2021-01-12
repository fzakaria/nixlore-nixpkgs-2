From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-cpufreq: init module
Date: Tue, 12 Jan 2021 01:50:07 +0000
Message-ID: <109065.rc555459021@nixpkgs.nixlore.dev>
In-Reply-To: <109065.rc555455919@nixpkgs.nixlore.dev>
References: <109065@nixpkgs.nixlore.dev> <109065.rc555455919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109065#discussion_r555459021
X-GitHub-Login: yeetpro420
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

This was just copied from the [upstream service file](https://github.com/AdnanHodzic/auto-cpufreq/blob/master/scripts/auto-cpufreq.service). it pipes `clear` to the file, so when you use `cat` it clears the previous logs. It spams the logs with a ton of info like current distro, kernel, and cpu state. I may just get rid of the logs, since they keep filling up with useless info.
