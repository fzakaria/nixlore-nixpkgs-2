From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Wed, 01 Dec 2021 11:06:46 +0000
Message-ID: <146909.c983531138@nixpkgs.nixlore.dev>
In-Reply-To: <146909@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#issuecomment-983531138
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use this module together with the Wordpress module, I get following error:
```
error: The unique option `services.mysql.package' is defined multiple times. Definition values:
- In `/nix/store/nkr0x1ycpiwwrwiaihyg1r00gsbp7dff-source/nixos/modules/services/web-apps/invoiceplane.nix': <derivation /nix/store/vkx5lsh9xn6vksxxp1m12ai4gksmpbrr-mariadb-server-10.6.5.drv>
- In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/web-apps/wordpress.nix': <derivation /nix/store/vkx5lsh9xn6vksxxp1m12ai4gksmpbrr-mariadb-server-10.6.5.drv>
(use '--show-trace' to show detailed location information)
```
How can I merge these options?

The code looks like this:
```
    services.mysql = mkIf (any (v: v.database.createLocally) (attrValues eachSite)) {
      enable = true;
      package = mkDefault pkgs.mariadb;
      ensureDatabases = mapAttrsToList (hostName: cfg: cfg.database.name) eachSite;
      ensureUsers = mapAttrsToList (hostName: cfg:
        { name = cfg.database.user;
          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
        }
      ) eachSite;
    };
```
