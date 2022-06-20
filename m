From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nfs: clean-up and RFC42 compliance
Date: Mon, 20 Jun 2022 13:09:10 +0000
Message-ID: <177601.rc901644597@nixpkgs.nixlore.dev>
In-Reply-To: <177601.rc900468587@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev> <177601.rc900468587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601#discussion_r901644597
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

I think (my opinion here) nproc, hostname, *Port, could be removed here as top level attributes. To keep the type checking: we can declare these options in settings directly.

Btw: there should also be an entry in the release notes, since the change to RFC42 format is a breaking change.
