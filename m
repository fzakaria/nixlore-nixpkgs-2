From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Wed, 03 Aug 2022 20:30:06 +0000
Message-ID: <185039.rc937107023@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc937091038@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc937091038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r937107023
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,249 @@
> [...]
> +            '';
> +          })];
> +      };
> +    };
> +
> +    environment.systemPackages = [
> +      patroni
> +      pkgs.python310Packages.pysyncobj

It provides `syncobj_admin` which is useful to manage RAFT, although it makes no sense to include it if RAFT is not enabled, I'll change that.
