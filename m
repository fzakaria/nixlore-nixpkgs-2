From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Fri, 09 Sep 2022 12:31:01 +0000
Message-ID: <190172.rc967017370@nixpkgs.nixlore.dev>
In-Reply-To: <190172.rc965307853@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.rc965307853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r967017370
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -0,0 +1,247 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "freshrss";
> +        Group = "freshrss";
> +        StateDirectory = "freshrss";
> +        WorkingDirectory = cfg.package;
> +      };

Something like [this](https://github.com/NixOS/nixpkgs/blob/c23131bc34da36f938c6f64de685afbd0f149039/nixos/modules/services/security/endlessh-go.nix#L98-L129). Just run your service through `systemd-analyze security` and patch out some holes.
