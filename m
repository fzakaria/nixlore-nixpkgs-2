From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ferretdb: init
Date: Fri, 13 Oct 2023 09:32:57 +0000
Message-ID: <231138.c1761212973@nixpkgs.nixlore.dev>
In-Reply-To: <231138@nixpkgs.nixlore.dev>
References: <231138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231138#issuecomment-1761212973
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, just DynamicUser. The username is the name of the unit.

Thank you for the suggestion, I did try with that configuration and it works properly:
```
  services.ferretdb = {
    enable = true;
    settings.FERRETDB_HANDLER = "pg";
    settings.FERRETDB_POSTGRESQL_URL = "postgres://ferretdb@localhost/ferretdb?host=/run/postgresql";
  };
  services.postgresql = {
    enable = true;
    ensureDatabases = [ "ferretdb" ];
    ensureUsers = [{
      name = "ferretdb";
      ensurePermissions."DATABASE ferretdb" = "ALL PRIVILEGES";
    }];
  };
  ```
