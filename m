From: "michaelglass" <michaelglass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux term info isn't defined on mac, so default tmux package has unexpected behavior
Date: Fri, 02 Dec 2022 16:55:27 +0000
Message-ID: <204144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204144
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
tmux 3.3 changes the default TERM to `tmux-256color`, which is invalid out of the box for Mac OS.  See [this note](https://github.com/tmux/tmux/issues/3218).

### Steps To Reproduce
1. install tmux from OS X and run tmux
2. from tmux, run vi

### Expected behavior
vi launches cleanly (this impacts a lot of terminal-things but vi is an obvious example)

### Screenshots / actual behavior
https://user-images.githubusercontent.com/60136/205343896-4923f676-fab0-491d-ba8a-6de871da91a9.png

### Additional context
Sure there are many solutions. I see two:
- making the tmux-256color term info dependency of mac tmux
- homebrew approaches this by [compiling tmux with a legacy TERM](https://github.com/Homebrew/homebrew-core/blob/master/Formula/tmux.rb#L64)

### Notify maintainers
@tobias-hammerschmidt @fpletz @SuperSandro2000 @rapenne-s
(you are all heroes thank u!)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
  ~ ❯ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                      3m 4s
these 2 paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/88v4kjvgwl71byfpvd0baviiq7l5appc-DarwinTools-1
  /nix/store/q5llpphnydm43r60h1rajw7wdjcb7z7i-nix-info
copying path '/nix/store/88v4kjvgwl71byfpvd0baviiq7l5appc-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/q5llpphnydm43r60h1rajw7wdjcb7z7i-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(michaelglass): `"darwin, nixpkgs-22.11, unstable"`
 - channels(root): `""`
 - nixpkgs: `/Users/michaelglass/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204144
