From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Add support for PostgreSQL in database.createLocally
Date: Fri, 07 Apr 2023 18:31:46 +0000
Message-ID: <225196.c1500532706@nixpkgs.nixlore.dev>
In-Reply-To: <225196@nixpkgs.nixlore.dev>
References: <225196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225196#issuecomment-1500532706
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you might want to add something like this:

```nix
  systemd.services."nextcloud-setup" = {
    requires = [ "postgresql.service" ];
    after = [ "postgresql.service" ];
  };
  ```
