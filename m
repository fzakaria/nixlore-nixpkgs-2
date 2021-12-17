From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Fri, 17 Dec 2021 14:37:22 +0000
Message-ID: <146011.rc771442474@nixpkgs.nixlore.dev>
In-Reply-To: <146011.rc759246143@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev> <146011.rc759246143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#discussion_r771442474
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "nncp";
> +        description = ''
> +          UNIX group that users must be in to use <literal>nncp</literal>.
> +        '';
> +      };

I would prefer to hardcode this group, but I would also like to allocate a uid:gid pair, this is a traditional unix style service and we still support those.
