From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add opensearch package and module
Date: Thu, 27 Oct 2022 21:48:22 +0000
Message-ID: <197800.rc1007409682@nixpkgs.nixlore.dev>
In-Reply-To: <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
References: <197800@nixpkgs.nixlore.dev> <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197800#discussion_r1007409682
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +      };
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/opensearch ${toString cfg.extraCmdLineOptions}";
> +        User = "opensearch";
> +        PermissionsStartOnly = true;
> +        LimitNOFILE = "1024000";
> +        Restart = "always";
> +        TimeoutStartSec = "infinity";

This is a `java` application so maybe this is the right value... but usually `infinity` isn't a great default. Why did you set this? Upstream recommendation?
