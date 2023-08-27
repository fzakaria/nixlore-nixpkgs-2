From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grafana-10.1.0.linux-amd64.tar.gz: hash changed
Date: Sun, 27 Aug 2023 04:46:55 +0000
Message-ID: <251713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251713
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
error: hash mismatch in fixed-output derivation '/nix/store/0qbjg9nh33sizg96g9k92ylgqdvaf4xg-grafana-10.1.0.linux-amd64.tar.gz.drv':
         specified: sha256-lgCSJgFcrZb4ki4/YdVRgXvVBjQrmEoTPf/KficA3sM=
            got:    sha256-QFRahjDyL7BNikK2cCsFLfu4/odDbkCxplf6f7yCezE=
```

from the nixpkgs I was using:

```
  srcStatic = fetchurl {
    url = "https://dl.grafana.com/oss/release/grafana-${version}.linux-amd64.tar.gz";
    hash = "sha256-lgCSJgFcrZb4ki4/YdVRgXvVBjQrmEoTPf/KficA3sM=";
  };
```

https://dl.grafana.com/oss/release/grafana-10.1.0.linux-amd64.tar.gz

Checking on another machine:
```
╭ zeph  ~/code/nixcfg 12sec 297ms ✘-1
╰─▶ nix-prefetch-url 'https://dl.grafana.com/oss/release/grafana-10.1.0.linux-amd64.tar.gz'
path is '/nix/store/qqj225x5ps5nw1vchjqzgxy5yyj9qbsc-grafana-10.1.0.linux-amd64.tar.gz'
0cbvhay7zyjplsql0vj3hzzbiyrd0lmp1dj2i96v0bzj6235lm20

╭ zeph  ~/code/nixcfg 15ms ✘1
╰─▶ nix hash to-sri 'sha256:0cbvhay7zyjplsql0vj3hzzbiyrd0lmp1dj2i96v0bzj6235lm20'
sha256-QFRahjDyL7BNikK2cCsFLfu4/odDbkCxplf6f7yCezE=
```


This seems odd, wanted to call it out in case there's a more concerning issue at hand.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251713
