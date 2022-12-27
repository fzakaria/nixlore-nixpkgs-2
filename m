From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add updater script for `xorg.*` packages
Date: Tue, 27 Dec 2022 15:00:57 +0000
Message-ID: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xorg.*` packages use https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl to generate about 200 packages based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xorg/tarballs.list tarball list.

There are a few problems with it:
1. It's tedious to update these packages: need to change the file, fetch 200 tarballs from internet to generate one hash
2. The autogeneration script injects questionable and outdated things like `hardeningDisable = [ "bindnow" "relro" ];`. I don't think it's relevant for most packages (or any at all).
3. It uses custom `builder.sh` we probably don't need any more.
4. It has massive overrides file
5. Most packages have no maintainer assigned. Probably because it's not as easy to plug yourself in via overrides.

~~I suggest moving packages out of `xorg.*` one by one until `xorg.*` disappears.~~

I suggest at least adding an updater that can handle there packages via `$ nix-shell maintainers/scripts/update.nix  --argstr package $p`. That way r-ryantm (or lazy me) can update packages at least individually.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207978
