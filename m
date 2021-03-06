From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could not find the Qt platform plugin "xcb" in "" while in wireshark nix-shell (installed version works fine)
Date: Sat, 06 Mar 2021 22:52:57 +0000
Message-ID: <115297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115297
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am trying to patch wireshark and while in `nix-shell -A wireshark`, after a `cmakeConfigurePhase && buildPhase`, trying to run the built binary fails with:
```
(ins)❯ ./run/wireshark 
23:28:42.652     Main Warn Could not find the Qt platform plugin "xcb" in ""
Aborted (core dumped)
```

If I take a look at my system wireshark `head /etc/profiles/per-user/teto/bin/wireshark`, it exports stuff like
```
export QT_PLUGIN_PATH='/nix/store/k7sjqfm8hc63s78c7xl9mqrkxmd2vfaz-qtbase-5.15.2-bin/lib/qt-5.15.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/bp2yjlck5gni5bc3grnz93w443xxi4q6-qtsvg-5.15.2-bin/lib/qt-5.15.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/wd7aaz5zlvqi6r197gx0733c240whnr9-qtdeclarative-5.15.2-bin/lib/qt-5.15.2/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
```
If I export these in my nix-shell then the error disappears.

I wonder if the qt hooks could automatically prefill the shellHook too ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115297
