From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Sat, 22 Jan 2022 00:15:56 +0000
Message-ID: <156071.rc790070731@nixpkgs.nixlore.dev>
In-Reply-To: <156071.patch.39b9cf311be0@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev> <156071.patch.39b9cf311be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#discussion_r790070731
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -685,6 +685,65 @@ in {
> [...]
> +    '';
> +
> +    createPartitions = ''
> +      machine.succeed(
> +          "sgdisk -Z /dev/vda",
> +          "sgdisk -n 1:0:+1M -n 2:0:+100M -n 3:0:+200M -N 4 -t 1:ef02 -t 2:8304 -t 3:8304 -t 4:8304 -c 2:root -c 3:root -c 4:root /dev/vda",
> +          "mkfs.bcachefs -L root --metadata_replicas 2 /dev/vda2 /dev/vda3 /dev/vda4",
> +          "mount -t bcachefs /dev/vda2:/dev/vda3:/dev/vda4 /mnt",

I notice that the front page of https://bcachefs.org/ gives this as the standard 'getting started' multi-device bcache filesystem:

```
bcachefs format /dev/sd[ab]1 \
    --foreground_target /dev/sda1 \
    --promote-target /dev/sda1 \
    --background_target /dev/sdb1
```

Ideally, our test would be as much like this as possible.

[When I try this](https://github.com/chkno/nixpkgs/commit/2c1045fcbce0e3fda34d92691886d21ee15562f4), it doesn't work. I get 

```
bcachefs: unrecognized option '--promote-target'
```
It seems to me that if users can't actually do what bcachefs.org says to do, NixOS doesn't really support bcachefs yet.

Can we make this canonical bcachefs.org invocation work, and then use it here for this test to ensure that it continues to work?
