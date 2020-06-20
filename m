From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux broken on macOS
Date: Sat, 20 Jun 2020 19:13:27 +0000
Message-ID: <91185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91185
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running tmux on macOS fails with the error:
```
➜ tmux
error creating /run/user/$(id -u)/tmux-501 (No such file or directory)
```

I've tracked down the issue to [this line](https://github.com/NixOS/nixpkgs/blob/132ace5fe60d50e45afa5904e0d85b83e376463f/nixos/modules/programs/tmux.nix#L180) which provides a default for the `TMUX_TMPDIR` value of `"/run/user/$(id -u)"`. Unfortunately, on macOS, there is no such `/run` directory, so the only option is to provide an override for `$XDG_RUNTIME_DIR`.

**To Reproduce**
Steps to reproduce the behavior:
1. Turn on Mac
2. Install Nix
3. Install tmux
4. Start tmux

**Notify maintainers**
@shlevy
@matthiasbeyer
@wkennington
@peterhoeg
@fpletz
@xrelkd
@Pamplemousse
@dezgeg
@tobias-hammerschmidt
@ruediger
@dupgit
@globin
@kimat
@Mic92
@ookhoi
@doronbehar
@darklajid
@LnL7
@kmille
@bjornfor
@aneeshusa
@7c6f434c

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(davidlewis): `"home-manager, nixpkgs-20.09pre230446.a84cbb60f02"`
 - nixpkgs: `/Users/davidlewis/.nix-defexpr/channels/nixpkgs`
```

**Random**
There seems to be a significant number of maintainers for this package based on what I've seen in GitHub. Sorry for notifying you all, I have no idea who would have been the best person to notify.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91185
