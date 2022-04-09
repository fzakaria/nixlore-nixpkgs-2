From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update ethminer to use addOpenGLRunpath
Date: Sat, 09 Apr 2022 17:00:20 +0000
Message-ID: <168018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168018
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently `ethminer` uses `wrapProgram` instead of patchelf:

https://github.com/NixOS/nixpkgs/blob/7689f188c97dfd95e2cd2b78522aaab7207d74ab/pkgs/tools/misc/ethminer/default.nix#L84

After which the NixOS module performs another, redundant, modification to the `LD_LIBRARY_PATH`:

https://github.com/NixOS/nixpkgs/pull/167209


### Solution

- [ ] `ethminer` should switch to  `addOpenGLRunpath`, conditionally on `cudaSupport`
- [ ] The NixOS module shouldn't touch `LD_LIBRARY_PATH`, but should check that `hardware.opengl.enable` is `true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168018
