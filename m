From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meson build issues during cross-compilation
Date: Sat, 13 Mar 2021 13:45:34 +0000
Message-ID: <116195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116195
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to have this in the issue tracker for later reference if anyone runs into this.

This is the error:

`Pkg-config binary for machine MachineChoice.BUILD not found. Giving up.`

It (probably?) means that you have to add `pkg-config` to `depsBuildBuild` (or make it if it doesn't exist yet). There, you need to add all the dependencies of the binary meson tries to generate / use on the build platform.

This has to do with the way meson handles builds. It's actually very nice that everything in meson is made so cross-compilation should be easy, but in nixpkgs you should keep this in mind.

Hope this helps for anyone seeing this problem in the future!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116195
