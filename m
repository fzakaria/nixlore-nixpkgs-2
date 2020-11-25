From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpv: enable sixel support
Date: Wed, 25 Nov 2020 05:45:10 +0000
Message-ID: <104865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104865
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The newest release of mpv added support for sixel output.

Test:
``` console
$ nix run 'nixpkgs#mlterm' 
# Inside mlterm
$ mpv --vo=sixel path-to-a-video
```
![image](https://user-images.githubusercontent.com/20448408/100187339-ea4ff900-2eb5-11eb-911e-3300dac9e362.png)

Tested using a 4K 60fps video from YouTube.

Closure:
- From: `/nix/store/xbxpclh4pbvx5is95935y9vhnvdbky7b-mpv-with-scripts-0.33.0	 426.6M`
- To:     `/nix/store/iddyc4azrdd334lkiilmmpmc48fb3qdv-mpv-with-scripts-0.33.0	 427.2M`

cc: @Ma27

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104865
base-commit: 3bff81a7fb8e6484bce4cf0fec159cbc307540bf
