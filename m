From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Mon, 30 Aug 2021 13:43:49 +0000
Message-ID: <135544.c908354901@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-908354901
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Ma27 and maintainers,

I just want to let you know that I was able to start my instance with NC version 20.0.0.11 installed in the SWcloud container (the one failing when I opened this issue, with the very same database) by disabling **all** the installed apps (I'll report the details in the upstream issue https://github.com/nextcloud/server/issues/28581).

After that the instance was running again:
```
#$ nixos-container run SWcloud -- nextcloud-occ maintenance:mode --off

#$ nixos-container run SWcloud -- nextcloud-occ upgrade
Nextcloud is already latest version

#$ nixos-container run SWcloud -- nextcloud-occ status
  - installed: true
  - version: 22.0.0.11
  - versionstring: 22.0.0
  - edition: 
```

After that I tried again to upgrade to NC 22.1 (via the updated nixpkg) but the upgrade failed the same way I reported in the first message of this thread.

Now I'm going to do further testing and debugging using the cloned NC 22.0 instance (database included).

Anyone interested can find further details and messages in the upstream issue https://github.com/nextcloud/server/issues/28581

I'm closing this issue since does not depend on the nextcloud22 NixOS package one

Thank you again and happy hacking! Gio'
