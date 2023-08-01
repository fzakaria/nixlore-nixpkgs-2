From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restartTriggers doesn't work for user services
Date: Tue, 01 Aug 2023 17:44:02 +0000
Message-ID: <246611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246611
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example:

```
      services.emacs = {
        enable = true;
      };
 ```
adding systemd.user.services.emacs.restartTriggers = [ ./init.el ]; will add X-Restart-Triggers to the user unit file.

But it won't have any effects or trigger any restarts on system rebuild.

nixos-options show thoes options exist, but looking into https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl, it seems doesn't take user services into account.

https://search.nixos.org/options?channel=unstable&show=systemd.user.services.%3Cname%3E.restartTriggers&from=0&size=50&sort=relevance&type=packages&query=systemd+triggers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246611
