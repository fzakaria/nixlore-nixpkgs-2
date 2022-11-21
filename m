From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Mon, 21 Nov 2022 15:15:55 +0000
Message-ID: <202180.c1322217461@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1322217461
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can create a folder using systemd-tmpfiles:
```
    systemd.tmpfiles.rules = lib.mkIf cfg.database.automaticBackup.enable [
      "d '${cfg.database.automaticBackup.directory}' 0750 ${cfg.user} ${cfg.group} - -"
      "z '${cfg.database.automaticBackup.directory}' 0750 ${cfg.user} ${cfg.group} - -"
    ]
```

You can add a Redis database? And add backup remote databses - https://github.com/NixOS/nixpkgs/pull/117126 and https://github.com/NixOS/nixpkgs/pull/117501
