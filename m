From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartctl_exporter ignores nvme devices by default
Date: Sun, 27 Aug 2023 15:52:52 +0000
Message-ID: <210041.c1694701149@nixpkgs.nixlore.dev>
In-Reply-To: <210041@nixpkgs.nixlore.dev>
References: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041#issuecomment-1694701149
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that we have smartctl running as non-root and collecting information from SATA devices. I don't know why your link claims it doesn't work (maybe it used not to?), but it does work now, so I won't try to investigate whether it used not to.

The issue here is that smartctl while running as non-root _and without access to open top-level NVMe devices_ won't collect from NVMe. The reason it doesn't have access to top-level NVMe devices is because they are not group-owned by `disk` in the default setup created by built-in udev rules.
