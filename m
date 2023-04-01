From: "alan-strohm" <alan-strohm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: don't assume virtio0 is using local-lvm storage
Date: Sat, 01 Apr 2023 21:34:50 +0000
Message-ID: <224171.c1493130470@nixpkgs.nixlore.dev>
In-Reply-To: <224171@nixpkgs.nixlore.dev>
References: <224171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224171#issuecomment-1493130470
X-GitHub-Login: alan-strohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did your node also have local-lvm storage?  With 2022.11 I get the following error:

TASK ERROR: command 'set -o pipefail && zstd -q -d -c /var/lib/vz/dump/vzdump-qemu-202-slim.vma.zst | vma extract -v -r /var/tmp/vzdumptmp1192287.fifo - /var/tmp/vzdumptmp1192287' failed: storage 'local-lvm' does not exist

For the command:
qm create 202 --archive /var/lib/vz/dump/vzdump-qemu-202-slim.vma.zst
