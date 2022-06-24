From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 24 Jun 2022 04:03:25 +0000
Message-ID: <178052.rc905698314@nixpkgs.nixlore.dev>
In-Reply-To: <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r905698314
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
> @@ -0,0 +1,135 @@
> [...]
> +        description = "User account under which Polaris runs.";
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "polaris";
> +        description = "Group under which Polaris is run.";
> +      };

I guess polaris reads music data from unkown paths so it makes sense that you might not want to use `DynamicUsers`.

Would it make sense to add an `extraGroups` option to make it easier to specify groups like `["media" "music"]` ?

Another option here is to use `DynamicUsers=` with `SupplementaryGroups=`

But that'd only work if the access to the media files is read only, or otherwise configured directly in the module rather than in the application
