From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Thu, 31 Mar 2022 18:02:23 +0000
Message-ID: <166601.rc839885691@nixpkgs.nixlore.dev>
In-Reply-To: <166601.patch.4de4bc48dbcc@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.patch.4de4bc48dbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r839885691
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tahoe.nix b/nixos/tests/tahoe.nix
> @@ -0,0 +1,49 @@
> [...]
> +            "expire.enabled" = "true";
> +            "expire.mode" = "age";
> +            "expire.override_lease_duration" = "1day";
> +          };
> +        };
> +      };
> +      users.users."tahoe.some_storage".group = "tahoe.some_storage";
> +      users.groups."tahoe.some_storage" = {};

I don't know if the fact that the Tahoe-LAFS service requires this user/group configuration is in line with current NixOS policy or just a bug in the Tahoe-LAFS service.
