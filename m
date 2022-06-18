From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nfs: clean-up and RFC42 compliance
Date: Sat, 18 Jun 2022 01:08:29 +0000
Message-ID: <177601.rc900634330@nixpkgs.nixlore.dev>
In-Reply-To: <177601.rc900468587@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev> <177601.rc900468587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601#discussion_r900634330
X-GitHub-Login: justinlovinger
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

Breaking backwards compatibility isn't uncommon, but I'm not sure what the exact procedure is.
