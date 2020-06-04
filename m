From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WeeChat scripts not found
Date: Thu, 04 Jun 2020 19:20:52 +0000
Message-ID: <89499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89499
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

WeeChat Python scripts aren't found in WeeChat. (It is very much possible that I'm doing something wrong. I tried to follow these instructions to the best of my understanding: https://nixos.org/nixpkgs/manual/#sec-weechat )

**To Reproduce**
Steps to reproduce the behavior:
1. Put this in `configuration.nix`:
```
environment.systemPackages = with pkgs; [
  weechat
];
nixpkgs.overlays = [
  (
    self: super: {
      weechat = super.weechat.override {
        configure = {availablePlugins, ...}: {
          scripts = with pkgs.weechatScripts; [
            weechat-matrix
            wee-slack
          ];
          plugins = builtins.attrValues availablePlugins;
        };
      };
    }
  )
];
```
2. Rebuild `sudo nixos-rebuild test`
3. Run `weechat`
4. In WeeChat, try to load weechat-matrix plugin: `/script load matrix.py`. WeeChat gives the following error: `python: script "matrix.py" not found`

**Expected behavior**

I would have expected weechat-matrix to load and then all the following steps to work: https://github.com/poljar/weechat-matrix#configuration

**Notify maintainers**

cc: @tilpner @lheckemann et al

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.09.git.0f5ce2fac0c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/etc/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: weechat weechat-matrix
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89499
