From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 04:56:02 +0000
Message-ID: <244737.c1647208756@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647208756
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Presumably, /run/wrappers got unmounted due to the systemctl isolate command, which stops all the mount units that are not dependencies of the switch-root target?

If this were a problem, *no configuration with systemd initrd would work*. But in fact, `initrd-switch-root.service` has `Wants=initrd-fs.target`, which keeps FSes around upon `isolate`.
