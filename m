From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nfs: clean-up and RFC42 compliance
Date: Mon, 20 Jun 2022 12:57:02 +0000
Message-ID: <177601.rc901633599@nixpkgs.nixlore.dev>
In-Reply-To: <177601.rc900468587@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev> <177601.rc900468587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601#discussion_r901633599
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
> @@ -1,175 +1,166 @@
> [...]
> -    '';
> -
> -    services.rpcbind.enable = true;
> +    services = {
> +      nfs.settings = recursiveUpdate
> +        {
> +          nfsd = { threads = cfg.nproc; }
> +            // optionalAttrs (cfg.hostName != null) { host = cfg.hostName; };

The main reason is really that sometimes options from an RFC42 modules are still promoted to the top level in order to ensure it can be easily referenced from elsewhere, for improved type checking and to easily apply a function to its contents or just any kind of special handling. 

We can always deprecate these if it makes sense - I just haven't really looked at if they should go from here.
