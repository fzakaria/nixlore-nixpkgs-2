From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Relate import services to zfs-import.target instead of local-fs
Date: Sat, 22 Jul 2023 00:35:37 +0000
Message-ID: <227208.c1646358153@nixpkgs.nixlore.dev>
In-Reply-To: <227208@nixpkgs.nixlore.dev>
References: <227208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227208#issuecomment-1646358153
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only potential issue I see with this PR is that anyone who has `/etc/crypttab` entries dependent on zvols will have their setup break with this new ordering. Or similar with `boot.initrd.luks.devices` entries and a zvol from a pool imported in systemd stage 1.
