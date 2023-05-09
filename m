From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrgb module: creates `OpenRGB.json` and `logs/` in root of filesystem
Date: Tue, 09 May 2023 02:11:24 +0000
Message-ID: <225762.c1539290101@nixpkgs.nixlore.dev>
In-Reply-To: <225762@nixpkgs.nixlore.dev>
References: <225762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225762#issuecomment-1539290101
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attempted to make a pr for this, githubs made it a nightmare so ill leave the relavent change here
```
systemd = {
      tmpfiles.rules = ["d /var/lib/OpenRGB 0755 root root -"];
      services.openrgb = {
        description = "OpenRGB server daemon";
        wantedBy = [ "multi-user.target" ];
        WorkingDirectory = "/var/lib/OpenRGB";
        serviceConfig = {
          ExecStart = "${cfg.package}/bin/openrgb --server --server-port ${toString cfg.server.port}";
          Restart = "always";
        };
```
an unrelated to this issue change from that PR attempt is amd i2c module name is `i2c-piix4` not `i2c-piix`
