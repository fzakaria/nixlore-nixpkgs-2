From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should dart and cache be made available when installing Flutter?
Date: Mon, 21 Sep 2020 15:59:59 +0000
Message-ID: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have installed flutter using Nix, everything related to flutter seems to be working great. Having some issues though when it comes to editor integration (I'm trying to set up Emacs with lsp-dart) . The problem seems to be that lsp-dart wants to use the dart version that comes with the flutter installation. Usually it can be found in `$FLUTTER_ROOT/bin/dart` and `$FLUTTER_ROOT/bin/cache`. I have found a solution where i edited `flutter.nix` to create symlinks to flutter unwrapped dir, where dart and cache is available. This doesn't integrate well with lsp-dart, but by setting the flutter sdk directory manually to the unwrapped dir in `/nix/store` I got it working. This will however require me to update my Emacs config whenever nix is changed.

I considered writing an overlay to take care of this, but as I'm pretty new to both nix and flutter I couldn't figure out where to begin. Therefore I decided to ask, how do you deal with dart and dart_analysis_server? Should dart and cache directory be made available somehow? 

Any help would be greatly appreciated! 

**Notify maintainers**
@babariviere 
@ericdallo 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-47-generic, Ubuntu, 20.04.1 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(storvik): `"home-manager, nixpkgs-21.03pre243111.51428e8d382"`
 - nixpkgs: `/home/storvik/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98405
