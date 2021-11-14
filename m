From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: disable kernel compatibility checks
Date: Sun, 14 Nov 2021 10:02:54 +0000
Message-ID: <145485.c968260240@nixpkgs.nixlore.dev>
In-Reply-To: <145485@nixpkgs.nixlore.dev>
References: <145485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145485#issuecomment-968260240
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering how `zfsUnstable` is used (e.g. it points to stable 2.1 on 21.05 because `zfsStable` is still 2.0.5 which doesn't support newer kenrels) I disagree.

> The version will have already passed an extensive test suite, but it is more likely to hit an undiscovered bug compared to running a released version of ZFS on Linux.

Throwing away all compatibility checks IMHO contradicts with this.

> What kind of flag are you thinking about?

Idk, `linuxPackages.zfs.override { disableCompatibilityCheck = true; }` for instance?
