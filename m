From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use package kanboard in NixOS?
Date: Thu, 18 Feb 2021 07:53:01 +0000
Message-ID: <113384.c781130223@nixpkgs.nixlore.dev>
In-Reply-To: <113384@nixpkgs.nixlore.dev>
References: <113384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113384#issuecomment-781130223
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  services.phpfpm.pools.kanboard = {
    user = "kanboard";
    group = "kanboard";
    settings = {
      "listen.group" = "nginx";
      "pm" = "static";
      "pm.max_children" = 4;
    };
  };
  users.users.kanboard.isSystemUser = true;
  users.groups.kanboard.members = ["kanboard"];

  services.nginx = {
    enable = true;
    virtualHosts."kanboard.example.org" = mkVHost {
      root = pkgs.buildEnv {
        name = "kanboard-configured";
        paths = [
          (pkgs.runCommand "kanboard-over" {meta.priority = 0;} ''
            mkdir -p $out
            for f in index.php jsonrpc.php ; do
              echo "<?php require('$out/config.php');" > $out/$f
              tail -n+2 ${pkgs.kanboard}/share/kanboard/$f \
                | sed 's^__DIR__^"${pkgs.kanboard}/share/kanboard"^' >> $out/$f
            done
            ln -s /var/lib/kanboard $out/data
            ln -s ${./kanboard-config.php} $out/config.php
          '')
          { outPath = "${pkgs.kanboard}/share/kanboard"; meta.priority = 10; }
        ];
      };
      locations = {
        "/".index = "index.php";
        "~ \\.php$" = {
          tryFiles = "$uri =404";
          extraConfig = ''
            fastcgi_pass unix:${config.services.phpfpm.pools.kanboard.socket};
          '';
        };
      };
    };
  };
}
```
Use with kanboard-config.php lying next to the nix configuration file.

Yes, it's terrible.
