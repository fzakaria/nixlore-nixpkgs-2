From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mastodon: not working 'tootctl media remove' in cron
Date: Mon, 15 Mar 2021 14:37:01 +0000
Message-ID: <116418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116418
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working `systemCronJobs`:
```
  services.cron = {
    enable = true;
    systemCronJobs = [
      "*/1  * * * * mastodon mastodon-env tootctl media remove --verbose --dry-run >/tmp/test.log 2>&1"
    ];
  };
```
error:
```
/nix/store/f7jzmxq9bpbxsg69cszx56mw14n115n5-bash-4.4-p23/bin/bash: mastodon-env: command not found
```

cc @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116418
