From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor aborts when started
Date: Mon, 03 Aug 2020 03:30:46 +0000
Message-ID: <93956.c667784169@nixpkgs.nixlore.dev>
In-Reply-To: <93956@nixpkgs.nixlore.dev>
References: <93956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93956#issuecomment-667784169
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That wrapper looks good to me. 

If I make a copy of the `cq-editor` wrapper and change all my store paths to point to nothing, ie.:
```
[nix-shell]$ cat ./cq-editor-bad 
#! /nix/store/58in3hsawf6g1adx99sphi460nzmaqxq-bash-4.4-p23/bin/bash -e
export QT_PLUGIN_PATH='/nix/store/zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz-qtsvg-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz-qtquickcontrols-5.12.7/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz-qtwayland-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
exec -a "$0" "/nix/store/dzpaw7whinw8pjmfs09wca76148xayjn-cq-editor-0.1.1/bin/.cq-editor-wrapped_"  "$@"
```
I can reproduce your log (just some different hashes on the store paths, as I would expect given we are probably building from different commits to nixpkgs). So that's why I'm suspecting `QT_PLUGIN_PATH`. 

When I create the VM above, my `cq-editor` wrapper is identical to the one I get through `nix-shell -p cq-editor`, is that the same for you? 

I'm running out of ideas here though. If you have the file `/nix/store/bbik3kdfb5chyxsam71i4cf16jk8r4ws-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so`, then with your wrapper `cq-editor` should be able to find it.

Also, regarding the correct way to wrap cq-editor, I got my nixpkgs manuals mixed up in my earlier comment. `nativeBuildInputs = [ wrapQtAppsHook ]` still only catches ELF binaries, the current method to wrap Python scripts like CQ-editor is with `mkDerivationWith` and then `wrapQtApp` in the fixup phase, like the current `cq-editor` expression does.
