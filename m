From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Wed, 02 Jun 2021 00:28:44 +0000
Message-ID: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once #125261 is merged, we'll have access to obsproject/obs-studio#4067, allowing OBS to load plugins from a custom path.

This adds a new function, `wrapOBS`, which allows users to customise their OBS with plugins like so:

```nix
wrapOBS {
  plugins = with obs-studio-plugins; [
    wlrobs
    obs-multi-rtmp
    obs-gstreamer
  ];
}
```

This also cleans up and moves the currently packaged OBS plugins to their own attrset, `obs-studio-plugins`.

`obs-v4l2sink` was removed entirely, as it's [now part of upstream](https://github.com/CatxFish/obs-v4l2sink/issues/56#issuecomment-753191690).

###### Motivation for this change

Fixes #77627. Impure hacks are no longer necessary in order to use OBS with plugins! :tada:

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125308
base-commit: 3209371bbe0b304a4cbb9bca3478c853105f18bd
