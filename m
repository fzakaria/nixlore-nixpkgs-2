From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: 0.1.2.1 -> 0.1.3
Date: Fri, 30 Apr 2021 19:33:59 +0000
Message-ID: <119615.rc624145020@nixpkgs.nixlore.dev>
In-Reply-To: <119615.rc623915828@nixpkgs.nixlore.dev>
References: <119615@nixpkgs.nixlore.dev> <119615.rc623915828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119615#discussion_r624145020
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
> @@ -25,6 +25,11 @@ import ./make-test-python.nix ({ pkgs, ...} :
>    testScript = { nodes, ... }: let
>      user = nodes.machine.config.users.users.alice;
>    in ''
> +    # Need to switch to a different VGA card / GPU driver because Cage segfaults with the default one (std):
> +    # machine # [   14.355893] .cage-wrapped[736]: segfault at 20 ip 00007f035fa0d8c7 sp 00007ffce9e4a2f0 error 4 in libwlroots.so.8[7f035fa07000+5a000]
> +    # machine # [   14.358108] Code: 4f a8 ff ff eb aa 0f 1f 44 00 00 c3 0f 1f 80 00 00 00 00 41 54 49 89 f4 55 31 ed 53 48 89 fb 48 8d 7f 18 48 8d 83 b8 00 00 00 <80> 7f 08 00 75 0d 48 83 3f 00 0f 85 91 00 00 00 48 89 fd 48 83 c7
> +    os.environ["QEMU_OPTS"] = "-vga virtio"

`QEMU_OPTS` is something that should be set by people running VM tests interactively, to do port forwardings etc.

We really should not poke with it from the test script - that's what `virtualisation.qemu.options` is for.

@Synthetica9 @primeos can one of you send another PR to clean this up?
