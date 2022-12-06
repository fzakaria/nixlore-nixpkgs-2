From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 06 Dec 2022 03:34:59 +0000
Message-ID: <204713.c1338694166@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#issuecomment-1338694166
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of the name `hardware.raid.swraid.monitor` if only because it expands to "hardware raid software raid" :P Something like `services.mdmonitor` or `services.mdcheck` would probably be better.

It's also probably better to use the upstream service units and patch in the correct paths. You can still do something like `systemd.services.mdcheck_start.environment.MDADM_CHECK_DURATION = cfg.checkDuration`, because NixOS will add that as a drop-in unit, which should override the env variable from the upstream unit.
