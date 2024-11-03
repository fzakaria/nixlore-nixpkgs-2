From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.binfmt.emulatedSystems requires compiling QEMU
Date: Sun, 03 Nov 2024 09:53:32 +0000
Message-ID: <221056.c2453348249@nixpkgs.nixlore.dev>
In-Reply-To: <221056@nixpkgs.nixlore.dev>
References: <221056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221056#issuecomment-2453348249
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I believe that was indeed fixed with #314998 laying the groundwork and 4658a06076ea881730dbb7acee879e90dcc435f5 in #334859 actually fixing it.

There is however a downside to the new approach: the closure size is bigger, since the package now contains 34 emulators instead of just one. To measure this, I added `qemu-user-orig-aarch64 = qemu.override { smartcardSupport = false; spiceSupport = false; openGLSupport = false; virglSupport = false; vncSupport = false; gtkSupport = false; sdlSupport = false; pulseSupport = false; smbdSupport = false; seccompSupport = false; hostCpuTargets = [ "aarch64-linux-user" ]; };` and `qemu-user-aarch64 = qemu-user.override { hostCpuTargets = [ "aarch64-linux-user" ]; };` to `pkgs/top-level/all-packages.nix`, built the two new packages and `qemu-user` and looked at the result with `nix-tree ./result`. The original `qemu-user` that was used before 4658a06076ea881730dbb7acee879e90dcc435f5 (built with a current Nixpkgs version) has a NAR size of 48.55 MiB and a total closure size of 135.71 MiB, while `qemu-user` has a NAR size of 112.63 MiB and a total closure size of 163.54 MiB. The size increase was less than I expected. But if we take `qemu-user` and let it build only for one architecture, we can make it much smaller than even the original `qemu-user` version, coming in with a NAR size of only 6.51 MiB and a total closure size of 57.42 MiB.
