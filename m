From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_fetchurl_can=E2=80=98t_be_used_to_download_files_(like_the_?= =?utf-8?q?nix-index_database)_which_contain_hashes_in_the_closure_of_fetc?= =?utf-8?q?hurl?=
Date: Wed, 15 Jun 2022 08:55:35 +0000
Message-ID: <177660.c1156190503@nixpkgs.nixlore.dev>
In-Reply-To: <177660@nixpkgs.nixlore.dev>
References: <177660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177660#issuecomment-1156190503
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae Oh, yeah you are right! This does not have anything to do with the mentioned PR. When I turn up the verbosity I get: 
```
scanning for references for output 'out' in temp location '/nix/store/46mpv8vifpdb1dhg3pc8y7c51r8bsx0b-index-x86_64-linux.drv.chroot/nix/store/5aaa60q677aflnin86qas5hgqp2mlbc0-index-x86_64-linux'
found reference to 'fz33c1mfi2krpg1lwzizfw28kj705yg0' at offset '33169'
```
that reference belongs to glibc. Of course the nix-index database contains tons of hashes of the packages currently in nixos-unstable. This explains why this looks like a regression, because fetchurl can‘t be used on a nix-index databases which contains a hash of one of the inputs of fetchurl. An old enough database should probably work. Also this explains why I have no trouble downloading the darwin db, but it probably won‘t work for people on darwin, which is kinda unfortunate.

It remains a) the question how to workaround it. And b) that the error message in Nix is really unhelpful.
