From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh has /usr/local/share/zsh/site-functions on fpath
Date: Fri, 27 Nov 2020 16:53:07 +0000
Message-ID: <105160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105160
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The zsh that nixpkgs (current staging-next branch) installs has `/usr/local/share/zsh` on its fpath, which causes builds of e.g., `gitstatusd` to attempt to load homebrew's ZSH completions if that is installed; that causes the compilation to not be hermetic, and makes the build hang because `compinit` complains about insecure completion directories & expects user input in response.

**To Reproduce**

(This is dangerous because it modifies the global environment. Leave a "spare" root terminal around so you can recover your system more easily)

1. `zsh -fvx -c 'echo $fpath'`
3. Observe that something like `/usr/local/share/zsh/site-functions /nix/store/s83nvpihzbyh2rxni9pgnwfgbwfraimg-zsh-5.8/share/zsh/site-functions /nix/store/s83nvpihzbyh2rxni9pgnwfgbwfraimg-zsh-5.8/share/zsh/5.8/functions` gets printed.

**Expected behavior**

The above should print only store directories.

**Screenshots**
(none)

**Additional context**
This affects the build of zsh plugins such as `gitstatusd`, which calls up an interactive zsh as a compile step, whereupon it blocks trying to read from a terminal that can never respond; that is not great, but we should make it impossible in the first place to affect the global build environment.

**Notify maintainers**
@pSub @mmlb @mweinelt

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(root): `"nixpkgs-21.03pre253014.6625284c397"`
 - channels(asf): `"darwin, nixpkgs-21.03pre253014.6625284c397"`
 - nixpkgs: `/Users/asf/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - gitAndTools.gitstatus
 - zsh
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105160
