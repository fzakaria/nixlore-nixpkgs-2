From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Fri, 08 Apr 2022 18:47:12 +0000
Message-ID: <166601.rc846393436@nixpkgs.nixlore.dev>
In-Reply-To: <166601.rc839885691@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.rc839885691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r846393436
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

Thanks!  On closer inspection, I found that master version of the service creates users without groups but then doesn't actually make the services run as the users it creates (they run as root).

So I made the service create the necessary groups and also run the services as the users it is creating.

I looked at using `DynamicUser` and that looks like a good future improvement.  I am not sure how to migrate existing installations to such a configuration though.  I believe using `DynamicUser` will require having the Tahoe-LAFS state beneath `/var/lib/<something>` but currently it is beneath `/var/db/tahoe-lafs`.

I suppose there could be two versions of the service, side-by-side, with `system.stateVersion` choosing between the non-DynamicUser and DynamicUser versions?

If that makes sense I might try it as a follow-up.
