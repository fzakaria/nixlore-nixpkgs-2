From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunar-archive-plugin: no xarchiver.tap
Date: Wed, 09 Aug 2023 20:17:57 +0000
Message-ID: <248192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248192
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The plugin has no `xarchiver.tap` file in `$out/libexec/thunar-archive-plugin/` so xarchiver can not be used for actions.
The `xarchiver.tap` file is in `$out/libexec/thunar-archive-plugin/` of xarchiver instead. But it can't be seen by thunar-archive-plugin. Adding both packages as plugins to xfce.thunar wraps them using symlinJoin, however, this has issues of its own (see #248177).

### Steps To Reproduce
Steps to reproduce the behavior:
1. use package: 
```nix
xfce.thunar.override {
    withPlugins = with pkgs; [
        xfce.thunar-archive-plugin
        xarchiver #this is where we can find /libexec/xarchiver.tap needed by thunar-archive-plugin
    ];
}
```
2. Open thunar
4. Right-click on a file and select `Create archive ...`

### Expected behavior
It should work

### Additional context
I linked an issue that would effectively solve this problem, so I'd advise to focus on this one instead.
I made this issue to pull attention and to provide a workaround for anyone, who just wants this to work.
Apply the following overlay:
```nix
(final: prev:
    xarchiver  = prev.xarchiver.overrideAttrs (old: {
        postInstall = ''
            rm -rf $out/libexec
        '';
    });

    xfce = prev.xfce.overrideScope (xfinal: xprev: 
        thunar-archive-plugin = xprev.thunar-archive-plugin.overrideAttrs (old: {
            postInstall = ''
                cp ${final.xarchiver}/libexec/thunar-archive-plugin/* $out/libexec/thunar-archive-plugin/
            '';
        });
    )
)
```
and remove xarchiver from `withPlugins` in `xfce.thunar.override`.
I tried symlinks, but it causes a collision if you're using home-manager

### Notify maintainers
@bobby285271
@romildo
@muscaln


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230805.5faab29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/hff7x2v1bpgklcyigawncql8p0jhmjpw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248192
