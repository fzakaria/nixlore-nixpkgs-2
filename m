From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.5.1 -> 0.6.5
Date: Sat, 05 Mar 2022 16:50:46 +0000
Message-ID: <157923.c1059795360@nixpkgs.nixlore.dev>
In-Reply-To: <157923@nixpkgs.nixlore.dev>
References: <157923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157923#issuecomment-1059795360
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to 0.6.5. I had thought of reorganizing the config, but I thought I might be too tempted to over-engineer it, and I am a first-time contributor. As of now the derivation maps a Nix attribute set directly to the dendrite yaml (as this derivation has always done). I have added (since 0.6.0) required options for db connection string urls, with defaults set to split sqlite databases. Upstream recommends postgres (single db) in production. The config then seems to be asking for some reduction:
```
services.dendrite = {
  enable = true;
  settings = let url = "postgres:///dendrite?host=/run/postgresql"; in {
    app_service_api.database.connection_string = url;
    media_api.database.connection_string = url;
    federation_api.database.connection_string = url;
    key_server.database.connection_string = url;
    room_server.database.connection_string = url;
    sync_api.database.connection_string = url;
    user_api.account_database.connection_string = url;
    user_api.device_database.connection_string = url;
    mscs.database.connection_string = url;
    global = {
      server_name = "example.com";
      private_key = "/var/lib/dendrite/matrix_key.pem";
    };
  };
};

services.postgresql = {
  enable = true;
  ensureDatabases = [ "dendrite" ];
  ensureUsers = [
    {
      name = "dendrite";
      ensurePermissions."DATABASE dendrite" = "ALL PRIVILEGES";
    }
  ];
};
```
But I will leave it for another contributor or another day.

I guess we are just waiting on review from someone on the maintainer list. Merge conflicts should be fixed
