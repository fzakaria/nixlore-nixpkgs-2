From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpv: fix vapoursynth path
Date: Tue, 24 Nov 2020 07:19:27 +0000
Message-ID: <104746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104746
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

MPV fails with `[vapoursynth] Could not initialize VapourSynth scripting.`, because python can't find vapoursynth module because of wrong path being set in wrapper:
```sh
export PYTHONPATH='/nix/store/lr6am5dlv3367d0ng4h04w8hpbhcwbvc-vapoursynth-R49/lib/lib/python3.8/site-packages'${PYTHONPATH:+':'}$PYTHONPATH
```
(Notice /lib/lib in path)

Can be reproduced with
```sh
cd ~/.config/mpv
echo > script.vpy
echo "vf=vapoursynth=~~/script.vpy" >> mpv.conf
```
And then opening any video

This issue is caused by f93918bdc387d353285f458c06c6a111ae90b7b2
In this commit line
```
      --prefix PYTHONPATH : "${vapoursynth}/lib/${python3.libPrefix}/site-packages:$PYTHONPATH"
```
was replaced by
```
       "--prefix" "PYTHONPATH" ":" "${mpv.vapoursynth}/lib/${mpv.vapoursynth.python3.sitePackages}"
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104746
base-commit: bd9aa37b72a57a0ea9caad786640d025e72ec447
