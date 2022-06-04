From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/asf: fix home directory permissions, for real
Date: Sat, 04 Jun 2022 18:14:00 +0000
Message-ID: <176133.c1146662411@nixpkgs.nixlore.dev>
In-Reply-To: <176133@nixpkgs.nixlore.dev>
References: <176133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176133#issuecomment-1146662411
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried it again, deleted all my asf stuff and restarted it with what is running on 22.05. Then when I updated to this branch (might also be from the other PR) it fails with `cp: cannot create regular file 'config/ASF.json': Read-only file system`. Only after I remove /var/lib/asf does it work.

The log tab still works for me, with and before this patch.

Also, I've forced pushed my commit again because the copying of the file wasn't optional resulting in an error if ipcPasswordFile was not set
