From: "rvem" <rvem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] youtrack: 2022.3.65371 -> 2023.3.23390
Date: Wed, 10 Jan 2024 14:58:41 +0000
Message-ID: <254214.rc1447502871@nixpkgs.nixlore.dev>
In-Reply-To: <254214.patch.7bb28aac245e@nixpkgs.nixlore.dev>
References: <254214@nixpkgs.nixlore.dev> <254214.patch.7bb28aac245e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254214#discussion_r1447502871
X-GitHub-Login: rvem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/youtrack.md b/nixos/modules/services/web-apps/youtrack.md
> @@ -0,0 +1,27 @@
> [...]
> +YouTrack exposes a web GUI installer on first login.
> +You need a token to access it.
> +You can find this token in the log of the `youtrack` service. The log line looks like
> +```
> +* JetBrains YouTrack 2023.3 Configuration Wizard will be available on [http://127.0.0.1:8090/?wizard_token=somelongtoken] after start
> +```
> +
> +## Upgrade from 2022.3 to 2023.x {#module-services-youtrack-upgrade-2022_3-2023_1}

I had issues with YouTrack DB migration while updating from `2022.3` to `2023.3`.
It was suggested to provide the `-J-Dexodus.entityStore.refactoring.forceAll=true` JVM option for the first YT startup after the upgrade. Perhaps, it's worth mentioning to save someone else time in the future.
However, I couldn't reproduce this on a small YT instance with a free license, so this might only affect some old-ish big YT installations.
