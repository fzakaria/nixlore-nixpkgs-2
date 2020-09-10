From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vulkan-loader: fix pkgconfig libdir path
Date: Thu, 10 Sep 2020 16:36:27 +0000
Message-ID: <97679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97679
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current `vulkan.pc` looks like this,
```
prefix=/nix/store/i4gpn47f359vdamcr40ada4nxpf6j9iz-vulkan-loader-1.2.131.2
exec_prefix=/nix/store/i4gpn47f359vdamcr40ada4nxpf6j9iz-vulkan-loader-1.2.131.2
libdir=${exec_prefix}//nix/store/i4gpn47f359vdamcr40ada4nxpf6j9iz-vulkan-loader-1.2.131.2/lib
includedir=/nix/store/spmvmf3gxcgrych5kiax3lv3wanbybc9-vulkan-headers-1.2.131.1/include

Name: Vulkan-Loader
Description: Vulkan Loader
Version: 1.2.131
Libs: -L${libdir} -lvulkan
Libs.private:  -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc
Cflags: -I${includedir}
```
###### Things done

With this change, `vulkan.pc` looks like this,
```
prefix=/nix/store/xl93a0vf6z98q39dy7i6405hdsk7khp1-vulkan-loader-1.2.131.2
exec_prefix=/nix/store/xl93a0vf6z98q39dy7i6405hdsk7khp1-vulkan-loader-1.2.131.2
libdir=/nix/store/xl93a0vf6z98q39dy7i6405hdsk7khp1-vulkan-loader-1.2.131.2/lib
includedir=/nix/store/spmvmf3gxcgrych5kiax3lv3wanbybc9-vulkan-headers-1.2.131.1/include

Name: Vulkan-Loader
Description: Vulkan Loader
Version: 1.2.131
Libs: -L${libdir} -lvulkan
Libs.private:  -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc
Cflags: -I${includedir}
```
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97679
base-commit: 2a0c15c4b196adba89301927b77ba301b1ec18bf
