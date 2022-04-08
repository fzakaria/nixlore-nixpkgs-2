From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.secrets omits key file and fails during initial installation
Date: Fri, 08 Apr 2022 20:51:32 +0000
Message-ID: <157989.c1093353883@nixpkgs.nixlore.dev>
In-Reply-To: <157989@nixpkgs.nixlore.dev>
References: <157989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157989#issuecomment-1093353883
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have faced that too, there seem to be a problem with `TMPDIR` here:
https://github.com/NixOS/nixpkgs/blob/ac8ded5c78b49f4d8141e7a3ea0c2f086a59a70c/nixos/modules/system/boot/stage-1.nix#L432

Not sure where it is set from, but its value should be relative to the chroot, e.g. `/tmp.torvrvFbQ5/initrd-secrets.XXXXXXXXXX`, not `/mnt/tmp.torvrvFbQ5/initrd-secrets.XXXXXXXXXX`.

It can be worked around by setting `TMPDIR` to an existing directory before installing/rebuilding, for example:
```shell
export TMPDIR=/tmp
```

Or by preparing a directory with `mktemp` yourself:

```shell
tmp="$(mktemp -d /mnt/tmp.XXXXXXXXXX)"
export TMPDIR="${tmp#/mnt}"
echo "${TMPDIR}" # /tmp.torvrvFbQ5
```
