From: "Dulanjala007" <Dulanjala007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim/wrapper.nix bug, wrapperArgs applied twice to makeWrapper
Date: Wed, 10 May 2023 21:46:48 +0000
Message-ID: <231172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231172
X-GitHub-Login: Dulanjala007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


https://github.com/NixOS/nixpkgs/blob/80e3487ed40c1e976f2484cb06bb8cce41ef9da2/pkgs/applications/editors/neovim/wrapper.nix#L38

 wrapperArgsStr  <<  lib.escapeShellArgs wrapperArgs

https://github.com/NixOS/nixpkgs/blob/80e3487ed40c1e976f2484cb06bb8cce41ef9da2/pkgs/applications/editors/neovim/wrapper.nix#L42

https://github.com/NixOS/nixpkgs/blob/80e3487ed40c1e976f2484cb06bb8cce41ef9da2/pkgs/applications/editors/neovim/wrapper.nix#L62-L66

finalMakeWrapperArgs << commonWrapperArgs  << wrapperArgs

https://github.com/NixOS/nixpkgs/blob/80e3487ed40c1e976f2484cb06bb8cce41ef9da2/pkgs/applications/editors/neovim/wrapper.nix#L132

makeWrapper  (finalMakeWrapperArgs: has wrapperArgs) (wrapperArgsStr: has wrapperArgs) <--- `wrapperArgs` applied twice..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231172
