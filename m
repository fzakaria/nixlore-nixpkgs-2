From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Thu, 06 Apr 2023 00:42:38 +0000
Message-ID: <221750.rc1159181072@nixpkgs.nixlore.dev>
In-Reply-To: <221750.rc1159163638@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.rc1159163638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1159181072
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -3,7 +3,101 @@
> [...]
> +      default = false;
> +      example = true;
> +      description = lib.mdDoc ''
> +        Defines whether hourly snapshots should be created.
> +      '';
> +    };
> +
> +    extraConfig = mkOption {

As noted in the description, keeping this keeps users from having to migrate to the new settings style immediately, and also provides an escape hatch if the snapper configuration format grows some new features in the future that the new settings style didn't anticipate. Just seemed prudent not to blow up a resource that is currently being used and may be useful later.
