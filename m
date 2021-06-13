From: "JOOpdenhoevel" <JOOpdenhoevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Sun, 13 Jun 2021 15:45:28 +0000
Message-ID: <126759.c860231471@nixpkgs.nixlore.dev>
In-Reply-To: <126759@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#issuecomment-860231471
X-GitHub-Login: JOOpdenhoevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None except that it leads to wet hooks. My pre-hook is
``` bash
if [ -d /snapshots/home ]
then
  btrfs subvolume delete /snapshots/home
fi
btrfs subvolume snapshot -r /home/ /snapshots/home
```
and my post-hook is
``` bash
btrfs subvolume delete /snapshots/home
```
If I had to use your recommended solution, I would need to write it thrice or even more often if things get more complicated (e.g. snapshoting multiple subvolumes). Adding it to the path via `extraPackages` leads to cleaner configurations and is more easily discovered by newcomers.
