From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Add solidity, update grammars
Date: Wed, 01 Mar 2023 21:45:34 +0000
Message-ID: <219056.c1450889851@nixpkgs.nixlore.dev>
In-Reply-To: <219056@nixpkgs.nixlore.dev>
References: <219056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219056#issuecomment-1450889851
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of the update script look good, but I'm having a bit of trouble testing the derivation's `tree-sitter` binary with the plugins, is there documentation on how it's supposed to work?

I'm gathering that I need a `config.json` in `$TREE_SITTER_DIR` that enumerates the `"parser-directories"` array with all of the plugin paths? I can't get `tree-sitter dump-languages` to show anything but empty (with or without this change).

Any protips appreciated for interacting with the `tree-sitter` binary in this build is appreciated. :)

Edit: I managed to make it work by creating a directory of `parsers` and symlinking the /nix/store/*tree-sitter-* directories into it, and using that as the `parser-directories` path. It's not ideal but confirmed that the solidity parser works. 🙃
