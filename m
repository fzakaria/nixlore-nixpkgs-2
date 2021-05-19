From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2 blkdeactivate shell script has incorrect hardcoded paths
Date: Wed, 19 May 2021 23:20:05 +0000
Message-ID: <123639.c844561117@nixpkgs.nixlore.dev>
In-Reply-To: <123639@nixpkgs.nixlore.dev>
References: <123639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123639#issuecomment-844561117
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a dependency cycle for `util-linux`, because `util-linux` depends (optionally, but on by default) on `systemd`, `systemd` (opt. but default) on `cryptsetup` and `cryptsetup` depends on `lvm2`.

`mdadm` depends on `util-linux` (because it needs blkid), therefore creating the same dependency cycle.
