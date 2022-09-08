From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG regression with YubiKey
Date: Thu, 08 Sep 2022 21:46:58 +0000
Message-ID: <188228.c1241266948@nixpkgs.nixlore.dev>
In-Reply-To: <188228@nixpkgs.nixlore.dev>
References: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228#issuecomment-1241266948
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still haven't properly learned how overlays work, could someone please tell me what I've misunderstood wrt. to the sugtested fixes above?

```
[2022-09-08 23:45:32] 0 user@machine:~/Documents/nix-config
-> $ git diff home-manager/programs/terminal/gpg-agent.nix

home-manager/programs/terminal/gpg-agent.nix

  1 ⋮    │{config, ...}:
    ⋮  1 │{config, pkgs, ...}:
  2 ⋮  2 │{
    ⋮  3 │  programs.gpg = {
    ⋮  4 │    enable = true;
    ⋮  5 │    package = pkgs.gnupg.overrideAttrs (final: prev: {
    ⋮  6 │      gnupg = prev.gnupg.overrideAttrs (old:
    ⋮  7 │        if old.version == "2.3.7" then {
    ⋮  8 │          patches = old.patches ++ [(final.fetchpatch {
    ⋮  9 │            name = "fix-yubikey.patch";
    ⋮ 10 │            url = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=patch;h=f34b9147eb3070bce80d53febaa564164cd6c977;hp=95651d1a4fec9bc5e36f623b2cdcc6a35e0c30bb";
    ⋮ 11 │            sha256 = "sha256-KD8H6N9oGx+85SetHx1OJku28J2dmsj/JkJudknCueU=";
    ⋮ 12 │          })];
    ⋮ 13 │        } else {}
    ⋮ 14 │      );
    ⋮ 15 │    });
    ⋮ 16 │  };
  3 ⋮ 17 │  services.gpg-agent = {
  4 ⋮ 18 │    enable = true;
  5 ⋮ 19 │    enableExtraSocket = true;
[2022-09-08 23:45:35] 0 user@machine:~/Documents/nix-config
-> $ home-manager build
warning: Git tree '/home/user/Documents/nix-config' is dirty
warning: Git tree '/home/user/Documents/nix-config' is dirty
error: attribute 'gnupg' missing

       at /nix/store/fjqmpfcydb2wby9j11xc0zyi25lcimcn-source/home-manager/programs/terminal/gpg-agent.nix:6:15:

            5|     package = pkgs.gnupg.overrideAttrs (final: prev: {
            6|       gnupg = prev.gnupg.overrideAttrs (old:
             |               ^
            7|         if old.version == "2.3.7" then {
(use '--show-trace' to show detailed location information)
[2022-09-08 23:45:45] 1 user@machine:~/Documents/nix-config
-> $ 
```

(Left column line numbers is old lines, right column line numbers are new/edited lines).
