From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nfs: clean-up and RFC42 compliance
Date: Fri, 17 Jun 2022 19:59:49 +0000
Message-ID: <177601.rc900468587@nixpkgs.nixlore.dev>
In-Reply-To: <177601.patch.9dc6d3f386d9@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev> <177601.patch.9dc6d3f386d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601#discussion_r900468587
X-GitHub-Login: markuskowa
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

The options that finally go into `settings` (nproc, hostname, *Port) are now declared outside `settings`. In the name of simplicity, wouldn't it be straight forward to either remove them or declare them inside settings?
For example now you set `services.nfsd.server.nproc`. It could be directly set as `services.nfs.server.settings.nfs.nproc`.

This of course breaks backwards compatibility, but would simplify the module.
