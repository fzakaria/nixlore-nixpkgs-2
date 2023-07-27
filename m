From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud occ can't find previewgenerator commands
Date: Thu, 27 Jul 2023 09:08:21 +0000
Message-ID: <245691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245691
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to write a module for the nextcloud apps "previewgenerator"
https://github.com/teto/home/blob/main/nixos/modules/nextcloud.nix (the full configuration of nextcloud being at https://github.com/teto/home/blob/15d453238e0f5f64484a2f23ce4620710b393a52/hosts/neotokyo/nextcloud.nix#L44 , i.e., previewgenerator is part of the installed applications)

I've restarted the phpfm-nextcloud service but even then:
```
Jul 27 10:33:46 myserver systemd[1]: Failed to start nextcloud-previewgenerator-cron.service.
Jul 27 10:33:46 myserver systemd[1]: nextcloud-previewgenerator-cron.service: Failed with result 'exit-code'.
Jul 27 10:33:46 myserver systemd[1]: nextcloud-previewgenerator-cron.service: Main process exited, code=exited, status=1/FAILURE
Jul 27 10:33:46 myserver nextcloud-occ[133702]:                                                   
Jul 27 10:33:46 myserver nextcloud-occ[133702]:       preview:reset-rendered-texts
Jul 27 10:33:46 myserver nextcloud-occ[133702]:       preview:repair
Jul 27 10:33:46 myserver nextcloud-occ[133702]:       preview:generate
Jul 27 10:33:46 myserver nextcloud-occ[133702]:       notification:generate
Jul 27 10:33:46 myserver nextcloud-occ[133702]:   Did you mean one of these?
Jul 27 10:33:46 myserver nextcloud-occ[133702]:                                                   
Jul 27 10:33:46 myserver nextcloud-occ[133702]:   Command "preview:pre-generate" is not defined.
Jul 27 10:33:46 myserver nextcloud-occ[133702]:                             
```
Seems like the commands installed by preview generator exist https://github.com/nextcloud/previewgenerator/tree/main/lib/Command
but probably `occ` doesn't see them, not sure how nix installs those commands (or nextcloud for what matters).

### Notify maintainers

### Metadata
nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245691
