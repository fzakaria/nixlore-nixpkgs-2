From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20210722 -> 20211215
Date: Sun, 19 Dec 2021 11:24:36 +0000
Message-ID: <151299.c997375022@nixpkgs.nixlore.dev>
In-Reply-To: <151299@nixpkgs.nixlore.dev>
References: <151299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151299#issuecomment-997375022
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`traceroute6` isn't used in Nixpkgs and for TFTP our modules already use different implementations:
```
nixos/modules/services/networking/atftpd.nix:      serviceConfig.ExecStart = "${pkgs.atftp}/sbin/atftpd --daemon --no-fork ${lib.concatStringsSep " " cfg.extraOptions} ${cfg.root}";
nixos/modules/services/networking/tftpd.nix:        server = "${pkgs.netkittftp}/sbin/in.tftpd";
```

So it shouldn't cause any breakages in Nixpkgs. We could write a NixOS changelog entry for users though.
