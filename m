From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: optionally disable overriding fileSystems
Date: Tue, 20 Jun 2023 23:59:07 +0000
Message-ID: <238847.c1599750924@nixpkgs.nixlore.dev>
In-Reply-To: <238847@nixpkgs.nixlore.dev>
References: <238847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238847#issuecomment-1599750924
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO just mapAttrs mkDefault for cfg.fileSystems

Two issues with that:

1. This would break the use case described in the comment above. Even if we `lib.mapAttrs mkVMOverride cfg.fileSystems` (which would make overriding verbose/complicated (e.g. mkOverride 5)), what happens if your configuration contains a filesystem that is not overriden by the qemu-vm module (e.g. `/home`)? It would just get merged in and break the VM.
2. You again would need to think about the VM even when you are e.g. designing a module for a disk image which is not very composable and just seems odd.
