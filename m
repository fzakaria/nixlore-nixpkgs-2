From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Tue, 31 Dec 2024 16:49:53 +0000
Message-ID: <189119.rc1900195355@nixpkgs.nixlore.dev>
In-Reply-To: <189119.rc959913072@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev> <189119.rc959913072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#discussion_r1900195355
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/alertmanager-executor.nix b/nixos/modules/services/monitoring/alertmanager-executor.nix
> @@ -0,0 +1,70 @@
> [...]
> +        isSystemUser = true;
> +        group = cfg.group;
> +      };
> +    };
> +
> +    users.groups = optionalAttrs (cfg.group == "alertmanager-executor") {
> +      alertmanager-executor = {};
> +    };

[Picked a random PR to try to progress]

I think this is the only outstanding review comment here, and per https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md / https://github.com/NixOS/nixpkgs/commit/4971ed01cbc149465443c5107ba3331d8fda39cc it looks like best practice is specifically to not specify static IDs.
