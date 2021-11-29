From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"Merge_pull_request_#141192_from_helsink?= =?utf-8?q?i-systems/feat/improve=E2=80=A6?=
Date: Mon, 29 Nov 2021 23:57:33 +0000
Message-ID: <147609.c982140711@nixpkgs.nixlore.dev>
In-Reply-To: <147609@nixpkgs.nixlore.dev>
References: <147609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147609#issuecomment-982140711
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI while updating the branch from https://github.com/NixOS/nixpkgs/pull/140669 I also found another issue:

* I have a testcase (https://github.com/NixOS/nixpkgs/pull/140669/files#diff-2c3c9f058a03d86f12ddaa23953c994c3533e9c71b5e1a62dd685479d9525f88R171) which checks whether new declarative containers are started when activating a new configuration on the host using `switch-to-configuration.pl`. The code also checks whether the network is correctly set up (i.e. whether the container's IPs are pingable).
* I confirmed that this broke with the changes from  #141192: the problem was that `$unitsToStop{$socket} = 1;` (https://github.com/NixOS/nixpkgs/pull/147609/files#diff-c5a656ad8eb4fd2a44c6523c5cfc4f0b670c231054f9f0533f78702ca06b8764R256) was missing. This caused `systemd-networkd.service` to be restarted, but the socket wasn't touched which caused an immediate restart of `systemd-networkd`, before `$out/activate` was executed (i.e. while `unitsToStop` were stopped).
* This caused another problem: networkd got restarted without knowing all new `.network`-units (including the one for the new container, these will be copied to `/etc` in an activation script). Networkd falls back to an internal unit for containers (https://github.com/systemd/systemd/blob/main/network/80-container-ve.network) which doesn't have the static IPs from the NixOS configuration and thus the container is up, but missing IPs from the configuration.
