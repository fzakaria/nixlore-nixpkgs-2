From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Mon, 10 Jul 2023 19:25:05 +0000
Message-ID: <241373.c1629591557@nixpkgs.nixlore.dev>
In-Reply-To: <241373@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#issuecomment-1629591557
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts/questions:

- We could make the store persistent by writing it to some persistent path and if it exists we just use it (and do not recreate it). This would work the same as it currently works for the root disk (from `virtualisation.diskImage`). However, I'm not sure this is a super elegant design. I myself have already wasted hours (hopefully only a few) by not realising that I need to clean up old state (e.g. disk images) myself. This seems to be a common concern: https://github.com/NixOS/nixpkgs/pull/238596#issuecomment-1605060276

- Ideally, we'd have an input-addressed caching mechanism that does not rely on derivations. Then we could cache the store image nicely in between invocations (since it is read-only).

- How do people usually use `darwin.builder`? Is it normally started once when the system boots up or is it repeatedly called on-demand? In the first case, the 20s delay is probably fine, in the second case that gets annoying quickly.

- For `darwin.builder` we could also use these options: 
  ```
  virtualisation.useBootLoader = true;
  virtualisation.directBoot.enable = true;
  ```
  Then you have a full disk image that is persistent and you can reuse without any rebuilding. You also don't incur the penalty of using a boot loader because `directBoot.enable` should forgo the boot loader. Maybe this is a more sensible option for `macos-builder`/`darwin.builder`?
