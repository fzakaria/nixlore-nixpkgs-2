From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Wed, 31 Aug 2022 22:14:18 +0000
Message-ID: <189119.rc960067578@nixpkgs.nixlore.dev>
In-Reply-To: <189119.rc959913072@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev> <189119.rc959913072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#discussion_r960067578
X-GitHub-Login: mmilata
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

My use-case needs the service to run under particular user, I suppose this requirement is not unusual since alertmanager-executor seems well suited for integrating alertmanager with 3rd party services using command-line tools. Not sure about ids.nix, looking at the file it seems that static ids should only be used when really necessary.
