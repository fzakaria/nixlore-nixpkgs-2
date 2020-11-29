From: "ohAitch" <ohAitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: magic-vlsi false build on macOS
Date: Sun, 29 Nov 2020 01:47:05 +0000
Message-ID: <105310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105310
X-GitHub-Login: ohAitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Magic appears to build, but errors on `dlopen(/nix/store/asdfhjkl-magic-vlsi-8.3.5/lib/magic/tcl/tclmagic.dylib)` when being run.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.magic-vlsi`
2. `magic`, see error
3. Belatedly notice `make[2]: *** No rule to make target '../graphics/libgraphics.o', needed by 'tclmagic.dylib'.  Stop.` in step 1 which failed to interrupt the build.

**Expected behavior**
Magic builds successfully on mac; barring that, somewhere in the install process it not building is detected, and a broken build is not linked into the environment.

**Screenshots**

[buildPhase.txt](https://github.com/NixOS/nixpkgs/files/5611508/buildPhase.txt)

https://user-images.githubusercontent.com/1857414/100529158-b0c30a80-31a1-11eb-8195-10717c2852fd.png

**Additional context**
This appears identical to an issue [reported upstream](http://www.opencircuitdesign.com/pipermail/magic-dev/2017/000697.html), I'm not sure if the straightforward resolution here is "find the earlier version which successfully built" or just "mark as unavailable on mac". I tried building 8.1.224 and it produced the same error, while 8.1.157 yields a [different one](https://github.com/cirosantilli/chat/issues/34) - something about needing csh?

**Notify maintainers**

@anna328p @thoughtpolice

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(fyr): `"nixpkgs-21.03pre254638.d47eb666b1e"`
 - nixpkgs: `/Users/fyr/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105310
