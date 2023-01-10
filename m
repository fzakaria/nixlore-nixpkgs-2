From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Tue, 10 Jan 2023 15:58:38 +0000
Message-ID: <205165.c1377486289@nixpkgs.nixlore.dev>
In-Reply-To: <205165@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#issuecomment-1377486289
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The group assignment comes from udev rule maintained by systemd upstream, see https://github.com/systemd/systemd/blob/0cf2dcf15402c60498165dbd3f14536766c05051/rules.d/50-udev-default.rules.in#L74.

Actually, it's unclear for me what causes that file to have effect. It's not present in `/etc/udev/rules.d` on the running system, and the rules that write out `rules.d` seem to suggest that neither it is in initrd. Does `systemd-udevd` look for rules at a relative path from its binary or something equally magical?
