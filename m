From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-based initrd: missing kernel modules for fs with type "auto"
Date: Tue, 06 Jun 2023 14:46:54 +0000
Message-ID: <225352.c1578907843@nixpkgs.nixlore.dev>
In-Reply-To: <225352@nixpkgs.nixlore.dev>
References: <225352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225352#issuecomment-1578907843
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this doesn't happen through a kernel module. `libblkid` looks for filesystem headers  and passes the right args to `mount`.

e.g. 

```
]$ sudo blkid -p /dev/vda2
/dev/vda2: LABEL="root-arm64" UUID="5b4420aa-fd59-497a-b951-f0e3cc3e3ef9" UUID_SUB="fda9c94c-da26-404f-a02b-deeb7dfe90aa" FSBLOCKSIZE="4096" BLOCK_SIZE="4096" FSLASTBLOCK="16514811" FSSIZE="67644665856" TYPE="btrfs" USAGE="filesystem" PART_ENTRY_SCHEME="gpt" PART_ENTRY_NAME="root-arm64" PART_ENTRY_UUID="4b850797-6770-48c2-b43f-f11813d83858" PART_ENTRY_TYPE="b921b045-1df0-41c3-af44-4c6f280d3fae" PART_ENTRY_FLAGS="0x800000000000000" PART_ENTRY_NUMBER="2" PART_ENTRY_OFFSET="2099200" PART_ENTRY_SIZE="132118488" PART_ENTRY_DISK="254:0"
```

So maybe we're not linking the `systemd` in initrd against `liblkid` ?
