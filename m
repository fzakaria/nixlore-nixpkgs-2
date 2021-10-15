From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Fri, 15 Oct 2021 18:05:51 +0000
Message-ID: <131118.c944495838@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-944495838
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying this out, but I'm running into the following:
```
Oct 15 18:00:09 meterkassie systemd[1]: Started Sanoid snapshot service.
Oct 15 18:00:10 meterkassie sanoid[4644]: Permission denied the ZFS utilities must be run as root.
Oct 15 18:00:10 meterkassie sanoid[4645]: Permission denied the ZFS utilities must be run as root.
Oct 15 18:00:10 meterkassie sanoid[4639]: CRITICAL ERROR: zfs snapshot state/photos@autosnap_2021-10-15_18:00:10_monthly failed, 256 at /nix/>
Oct 15 18:00:10 meterkassie sanoid[4647]: Permission denied the ZFS utilities must be run as root.
```

Which to me seems like the ExecStartPre lines are not running as root? Even though they are prefixed with `+`. Anybody ran into this before?
