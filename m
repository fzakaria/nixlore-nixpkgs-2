From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The matomo web-analytics service has a constrained url for archiving requests
Date: Fri, 22 Jan 2021 22:01:24 +0000
Message-ID: <110547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110547
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mamoto service is a self-hosted and open source alternative to google analytics.
I managed to make the [matomo service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/matomo.nix) almost work except for a constrained url in the nix module.  

**Expected behavior**
When archiving requests. I would expect the matomo service to allow me to configure the url of the service, for instance
```
matomo-console core:archive --url=https://matomo.mywebsite.com
```
intsead I am constrained to this
```
matomo-console core:archive --url=https://${user}.${fqdn}"
``` 
and `fqdn` is grosso modo `config.networking.hostName+config.networking.domain` IIUC.

**Additional context**
I know that the default config using NGINX should make the choice of the url for me, but I want to use the caddy server, since it is already running on the machine. There is an option in the matomo module anyway and the url of the service is free so the functioning is misleading right now.

Here is my config 
```
services.matomo = {
    enable = true;
    webServerUser = "caddy";
};
```
and the caddy config
```
"https://matomo.pambda.com" {
  root * ${pkgs.matomo}/share
  php_fastcgi / unix/${fpm.socket}
  php_fastcgi /index.php  unix/${fpm.socket}
  php_fastcgi /matomo.php unix/${fpm.socket}
  php_fastcgi /piwik.php  unix/${fpm.socket}
  file_server
}'';
```
with `fpm = config.services.phpfpm.pools.matomo`

The package of matomo is a bit outdated, but [matomo4nix](https://git.helsinki.tools/helsinki-systems/matomo4nix) has recent updates.

**Suggestion**

Maybe we could add an option in the module that would set the url used when archiving.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110547
