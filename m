From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Thu, 19 Jan 2023 18:30:56 +0000
Message-ID: <210666.rc1081666117@nixpkgs.nixlore.dev>
In-Reply-To: <210666.rc1081489161@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.rc1081489161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1081666117
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,291 @@
> [...]
> +      description = "Notifies autosuspend about suspension";
> +      documentation = ["https://autosuspend.readthedocs.io/en/latest/systemd_integration.html"];
> +      wantedBy = ["sleep.target"];
> +      after = ["sleep.target"];
> +      serviceConfig = {
> +        ExecStart = ''${autosuspend}/bin/autosuspend -l ${autosuspend}/etc/autosuspend-logging.conf -c ${autosuspend-conf} presuspend'';
> +      };
> +    };

if it's the upstream unit we should indeed probably leave it.
