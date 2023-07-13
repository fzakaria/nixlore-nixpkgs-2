From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: 0.3.3 -> 0.4.0
Date: Thu, 13 Jul 2023 16:18:41 +0000
Message-ID: <243218.c1634530059@nixpkgs.nixlore.dev>
In-Reply-To: <243218@nixpkgs.nixlore.dev>
References: <243218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243218#issuecomment-1634530059
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically,
```nix
    systemd.services.pict-rs = {
      environment = {
        PICTRS__PATH = cfg.dataDir;
        PICTRS__ADDR = "${cfg.address}:${toString cfg.port}";
      };
```
could change to
```nix
    systemd.services.pict-rs = {
      environment = {
        PICTRS__OLD_DB__PATH = cfg.dataDir;
        PICTRS__REPO__PATH = "${cfg.dataDir}/sled-repo";
        PICTRS__STORE__PATH = "${cfg.dataDir}/files";
        PICTRS__SERVER__ADDR = "${cfg.address}:${toString cfg.port}";
      };
```
This would prevent disruption for users on upgrade, but doesn't expose pict-rs full configuration. I think expanding the scope of configuration for pict-rs on nixos is probably best reserved for a different PR
