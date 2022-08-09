From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: Throw better function-in-list error
Date: Tue, 09 Aug 2022 19:28:33 +0000
Message-ID: <185827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185827
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This improves the error message for one of the most common errors when
configuring a NixOS system, where users try to add a customization to an
installed package like this:

    environment.systemPackages = with pkgs; [
      pass.override { x11Support = false; }
    ];

unfortunately spaces act as a list separator in this case, creating two
separate list elements and a rather poor error message:

    error: A definition for option `environment.systemPackages.[definition 1-entry 1]' is not of type `package'. Definition values:
           - In `/home/infinisil/src/nixpkgs/config.nix': <function, args: {buildEnv, coreutils, dmenu?, dmenu-wayland?, dmenuSupport?, fetchurl, findutils, getopt, git, gnugrep, gnupg, gnused, lib, makeWrapper, openssl, pass, pkgs, procps, qrencode, stdenv, symlinkJoin, tombPluginSupport?, tree, waylandSupport?, which, wl-clipboard?, x11Support?, xclip?, xdotool?, ydotool?}>

This commit improves this error message to the following:

    error: A list element definition for option `environment.systemPackages' is not of type `package', but a function. Definition values:
           - In `/home/infinisil/src/nixpkgs/config.nix': <function, args: {buildEnv, coreutils, dmenu?, dmenu-wayland?, dmenuSupport?, fetchurl, findutils, getopt, git, gnugrep, gnupg, gnused, lib, makeWrapper, openssh, openssl, pass, pkgs, procps, qrencode, stdenv, symlinkJoin, tombPluginSupport?, tree, waylandSupport?, which, wl-clipboard?, x11Support?, xclip?, xdotool?, ydotool?}>
           Did you mean to apply the function to the next element instead? Add parenthesis to do so, e.g. like this:
               environment.systemPackages = [
                 (neovim.override { vimAlias = true; })
               ]

I'd appreciate suggestions for improved wording/display of this error

###### Things done

- [x] Manually tested this error message
- [ ] Added a test case for this

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185827
base-commit: 97dfd0e253db1488b15fadf857af410732840d08
