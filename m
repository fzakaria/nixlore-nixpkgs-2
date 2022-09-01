From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Thu, 01 Sep 2022 07:35:17 +0000
Message-ID: <189119.rc960316025@nixpkgs.nixlore.dev>
In-Reply-To: <189119.rc959913072@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev> <189119.rc959913072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#discussion_r960316025
X-GitHub-Login: azahi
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

Hmm, I still think we should add to ids since the service could write and read from multiple files, let's see what other people think about this.
