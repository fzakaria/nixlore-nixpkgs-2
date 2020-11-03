From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promtail: Add a promtail module
Date: Tue, 03 Nov 2020 20:20:02 +0000
Message-ID: <102541.rc516932787@nixpkgs.nixlore.dev>
In-Reply-To: <102541.patch.54217cac698f@nixpkgs.nixlore.dev>
References: <102541@nixpkgs.nixlore.dev> <102541.patch.54217cac698f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102541#discussion_r516932787
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
> @@ -0,0 +1,95 @@
> [...]
> +      });
> +    };
> +
> +    users.groups.promtail = {};
> +    users.users.promtail = {
> +      description = "Promtail service user";
> +      isSystemUser = true;
> +      group = "promtail";

I wonder if the default usecase would be logging the journal, then it would be advantgeous to add

```
extraGroups = lib.mkDefault [ "systemd-journal" ];
```
