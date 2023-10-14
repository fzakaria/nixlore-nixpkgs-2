From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Sat, 14 Oct 2023 07:24:58 +0000
Message-ID: <207339.c1762695954@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1762695954
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered similiar issues with Chrome/Electron/WebKitGTK apps (cursor fall back to some kind of default X cursors instead of using DE theme). The solution I found (before discovering this issue) is to symlink the cursor theme to one of the `$XCURSOR_PATH` as `default`.

A more NixOS way is to add this package (e.g. `users.users.<name>.packages`):
```nix
      (pkgs.runCommandLocal "breeze-cursors-fix" {} ''
        dir=$out/share/icons
        mkdir -p $dir
        ln -s ${breeze-qt5}/share/icons/breeze_cursors $dir/default
      '')
```
(Swap Breeze with any theme you prefer)
