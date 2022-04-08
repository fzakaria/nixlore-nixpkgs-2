From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Fri, 08 Apr 2022 19:31:01 +0000
Message-ID: <166601.rc846422518@nixpkgs.nixlore.dev>
In-Reply-To: <166601.rc839885691@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.rc839885691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r846422518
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

Also, I suppose that it isn't necessarily simple.  If /var/lib and /var/db are on different filesystems then there is a non-trivial chance of the move failing.  A storage-enabled Tahoe-LAFS node should be expected to have a lot of data in its node directory (arbitrarily large amounts, basically).
