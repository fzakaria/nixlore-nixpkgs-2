From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-based initrd: missing kernel modules for fs with type "auto"
Date: Sun, 17 Aug 2025 06:37:00 +0000
Message-ID: <225352.c3194170992@nixpkgs.nixlore.dev>
In-Reply-To: <225352@nixpkgs.nixlore.dev>
References: <225352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225352#issuecomment-3194170992
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think there's a bug here at all. With `fsType = "auto"`, we can't know which file systems to enable in initrd to support it. You can manually enable extra file systems with stuff like `boot.initrd.supportedFilesystems = [ "ext4" "btrfs" ];`

But the failure mode is quite bad, isn't it ("fail to boot"). Shouldn't "auto" be rejected at eval time at least?
