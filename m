From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Fri, 23 Dec 2022 19:58:49 +0000
Message-ID: <181013.rc1056628144@nixpkgs.nixlore.dev>
In-Reply-To: <181013.patch.7fb4aae81f3a@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.patch.7fb4aae81f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r1056628144
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,136 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      restartTriggers = [ config.environment.etc."peroxide.conf".source ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "peroxide";
> +        ConfigurationDirectory = "peroxide";

`ConfigurationDirectory` and `ConfigurationDirectoryMode` should be dropped.
