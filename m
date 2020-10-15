From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/powerdns: use upstream systemd unit
Date: Thu, 15 Oct 2020 12:39:23 +0000
Message-ID: <100063.c709291351@nixpkgs.nixlore.dev>
In-Reply-To: <100063@nixpkgs.nixlore.dev>
References: <100063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100063#issuecomment-709291351
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran some minimal testing with the `gmysql` backend using this configuration:
```
  services.mysql.enable = true;
  services.mysql.package = pkgs.mariadb;
  services.mysql.ensureDatabases = [ "powerdns" ];
  services.mysql.ensureUsers = [
    { name = "pdns";
      ensurePermissions = { "powerdns.*" = "ALL PRIVILEGES"; };
    }
  ];

  services.powerdns.enable = true;
  services.powerdns.extraConfig = ''
    launch=gmysql
    gmysql-user=pdns
    gmysql-host=localhost
  '';
```

From there I was able to create and edit a zone using `pdnsutil` (more specifically, `sudo -u pdns EDITOR=nano pdnsutil`...).
