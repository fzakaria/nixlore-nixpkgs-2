From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-based initrd: missing kernel modules for fs with type "auto"
Date: Sat, 16 Aug 2025 20:05:26 +0000
Message-ID: <225352.c3193881146@nixpkgs.nixlore.dev>
In-Reply-To: <225352@nixpkgs.nixlore.dev>
References: <225352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225352#issuecomment-3193881146
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's a bug here at all. With `fsType = "auto"`, we can't know which file systems to enable in initrd to support it. You can manually enable extra file systems with stuff like `boot.initrd.supportedFilesystems = [ "ext4" "btrfs" ];`
