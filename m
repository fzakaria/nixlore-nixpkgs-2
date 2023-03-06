From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fastly: fastly compute serve does not work, viceroy not nix'fieid
Date: Mon, 06 Mar 2023 22:20:47 +0000
Message-ID: <219897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219897
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fastly compute serve` command uses the Rust program <https://github.com/fastly/Viceroy/> to run stuff. It automatically fetches the latest release, but then that binary doesn’t work:
```
$ fastly compute serve
…

✓ Fetching latest Viceroy release
✓ Running local server

INFO: Command output:
--------------------------------------------------------------------------------
--------------------------------------------------------------------------------

ERROR: fork/exec /home/jojo/.config/fastly/viceroy: no such file or directory.

This error may be caused by a problem with your host environment, for example too-restrictive file permissions, files that already exist, or a full disk.
```
As usual on NixOS, the wrong linker is the (or at least one) problem:
```
/home/jojo/.config/fastly/viceroy: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=ad6929dea160708e4501e5e365ca6b80469a480e, for GNU/Linux 3.2.0, stripped
```
I see two possible ways to approach the problem:

 1. Package `viceroy` for nixpkgs (straightforward `rustPlatform.buildRustPackage` seems to work), patch `fastly` to always use that version, disable auto-updating `viceroy`.
 2. Let `fastly` fetch the binary release, but patch it to run `patchelf` on it after downloading.

@ereslibre @shyim, do you have thoughts on this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219897
