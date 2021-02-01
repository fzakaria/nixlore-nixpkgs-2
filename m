From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.phpfpm` creates a master process for every pool
Date: Mon, 01 Feb 2021 14:40:57 +0000
Message-ID: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
"When using PHP-FPM, a separate service specifically designed for processing PHP scripts handles the task. Internally, PHP-FPM is organized as a “master process” managing pools of individual “worker processes." (ref: https://www.inmotionhosting.com/support/server/php-fpm/php-fpm-the-future-of-php-handling/)

So when you create e.g. 2 pools with `services.phpfpm` options you expect to have one master process and then worker processes (this depends on how you configure your pools).
What you do not expect is to have one master process for each pool.

And this is exactly what happens.

**To Reproduce**
Import these 2 configuration files to the `configuration.nix`:
```
{ pkgs, lib, config, ... }:
let
  app = "phpdemo1";
  domain = "${app}.example.com";
  dataDir = "/srv/http/${domain}";
in {
  services.phpfpm.pools.${app} = {
    user = app;
    settings = {
      "listen.owner" = config.services.nginx.user;
      "pm" = "dynamic";
      "pm.max_children" = 32;
      "pm.max_requests" = 500;
      "pm.start_servers" = 2;
      "pm.min_spare_servers" = 2;
      "pm.max_spare_servers" = 5;
      "php_admin_value[error_log]" = "stderr";
      "php_admin_flag[log_errors]" = true;
      "catch_workers_output" = true;
    };
    phpEnv."PATH" = lib.makeBinPath [ pkgs.php ];
  };
  services.nginx = {
    enable = true;
    virtualHosts.${domain}.locations."/" = {
      root = dataDir;
      extraConfig = ''
        fastcgi_split_path_info ^(.+\.php)(/.+)$;
        fastcgi_pass unix:${config.services.phpfpm.pools.${app}.socket};
        include ${pkgs.nginx}/conf/fastcgi_params;
        include ${pkgs.nginx}/conf/fastcgi.conf;
      '';
     };
  };
  users.users.${app} = {
    isSystemUser = true;
    createHome = true;
    home = dataDir;
    group  = app;
  };
  users.groups.${app} = {};
}
```
and
```
{ pkgs, lib, config, ... }:
let
  app = "phpdemo1";
  domain = "${app}.example.com";
  dataDir = "/srv/http/${domain}";
in {
... // the rest of the config is the same as the above one
```
_This phpfpm config is taken from here: https://nixos.wiki/wiki/Phpfpm_

**Expected behavior**

I would expect to have 1 master phpfpm process and multiple pools. E.g.

https://user-images.githubusercontent.com/7062631/106472996-8ba18f80-64a3-11eb-939d-4af23a8afcde.png

But we have 3 master processes. Run `ps aux | grep "php-fpm: master" | wc -l` to verify it.

**Screenshots**
https://user-images.githubusercontent.com/7062631/106470343-a7576680-64a0-11eb-864d-9863e4e2107f.png

**Additional context**
From what I have gathered this is the problem:
https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/services/web-servers/phpfpm/default.nix#L15 -> services.phpfpm creates a `phpfpm-${pool}.conf` file for each pool and because of this we need to run a master process for each pool.

If `services.phpfpm` would write to one `phpfpm.conf` file and we would have all the pools defined in one file and all the global phpfpm settings would be also applied to all the pools (defined in that file).

I understand that sometimes you want to have additional isolation and having a different phpfpm master process for each pool can be useful in some cases, but I don't think this should be by default.

With the current settings if you would like to run e.g. 150 PHP sites you would need to run 150 phpfpm master processes + additional workers. I can't see a scenario where someone would want this.
What you would want is to have 1 master process and then worker processes defined with pools.

**Notify maintainers**

cc (based on git blame/history) @aanderse, @rickynils, @fpletz

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"`:
```
 $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.09.2557.ffce5a082b4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2557.ffce5a082b4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111570
