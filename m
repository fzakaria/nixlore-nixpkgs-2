From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Mon, 09 May 2022 10:36:42 +0000
Message-ID: <166601.rc867872486@nixpkgs.nixlore.dev>
In-Reply-To: <166601.rc839885691@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.rc839885691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r867872486
X-GitHub-Login: aanderse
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

Sometimes it can be worth mentioning a breaking change in release notes and requiring a minimal manual interaction from the user, like `sudo mv oldstatedir newstatedir`. This avoids code smell, maintenance burden, etc...

This approach should be used sparingly and only when it greatly simplifies things.
