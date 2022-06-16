From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64 bootstrap files
Date: Thu, 16 Jun 2022 08:26:12 +0000
Message-ID: <177001.c1157380158@nixpkgs.nixlore.dev>
In-Reply-To: <177001@nixpkgs.nixlore.dev>
References: <177001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177001#issuecomment-1157380158
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so after 12h of compilation, Nix started to compile the "real" gcc, but it failed with [this output](https://gist.github.com/minijackson/e75be44665a681d811b4c4eb8ba62645), apparently because the C preprocessor isn't there/detected? But it succeeded in compiling bison, gettext, perl, and other things, so it could be a bug elsewhere, but I'm not sure where.

On another note, would it be possible to replace the value of `system` by the config `config` on in nixpkgs systems attrset? Right now cross-compiling for `powerpc64-linux` and `powerpc64-unknown-linux-gnu` leads to two different builds of gcc and the rest, to my knowledge only because the name differs.
