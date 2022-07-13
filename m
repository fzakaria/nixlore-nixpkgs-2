From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nfs: clean-up and RFC42 compliance
Date: Wed, 13 Jul 2022 12:18:04 +0000
Message-ID: <177601.rc920008762@nixpkgs.nixlore.dev>
In-Reply-To: <177601.rc900468587@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev> <177601.rc900468587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601#discussion_r920008762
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

This can be done by defining `settings` as a submodule instead and use the `freeformType` to set it to ini format:
```
settings = {
  type = types.submodule {
          freeformType = (pkgs.formats.ini).type;

          options.threads = {
            nproc = mkOption { ... };
          };
   ...
  };
};
```
The possibility is mentioned in the RFC itself: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1
