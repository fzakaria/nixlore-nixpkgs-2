From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Wed, 10 Jan 2024 18:04:22 +0000
Message-ID: <169733.c1885360884@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-1885360884
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit this issue and can confirm that it was garbage collected:

```
  File: /var/lib/nextcloud/config/override.config.php -> /nix/store/i02v5w7980vilqrmmhmazwjkissqkcxj-nextcloud-config.php
```

```
Jan 08 00:03:46 cloudsgate nix-gc-start[99923]: deleting '/nix/store/i02v5w7980vilqrmmhmazwjkissqkcxj-nextcloud-config.php'
```

Which is roughly a month after `nextcloud-setup` last ran, and matches `--delete-older-than 30d` from my settings:

```
     Active: inactive (dead) since Thu 2023-12-07 17:25:40 PST; 1 month 3 days ago
```

Is there anything else I can grab which will help?
