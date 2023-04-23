From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: Fix install phase parallelism and harden against future failures
Date: Sun, 23 Apr 2023 09:20:00 +0000
Message-ID: <227677.r1396872352@nixpkgs.nixlore.dev>
In-Reply-To: <227677@nixpkgs.nixlore.dev>
References: <227677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227677#pullrequestreview-1396872352
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, but the build is failing for me with:

```
if test -d /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/icons/locolor/16x16/apps -a -w /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/icons/locolor/16x16/apps \
        -a ! -f /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/icons/locolor/16x16/apps/gvim.png; then \
   cp ../runtime/vim16x16.png /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/icons/locolor/16x16/apps/gvim.png; \
fi
if test -d /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/applications -a -w /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/applications; then \
   if test -f po/vim.desktop -a -f po/gvim.desktop; then \
        cp po/vim.desktop po/gvim.desktop \
                /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/applications; \
   else \
        cp ../runtime/vim.desktop \
                ../runtime/gvim.desktop \
                /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/applications; \
   fi; \
   if test -z "" -a -x ""; then \
       -q /nix/store/3aip4s6qj3v0bkvp7p37g84n4iyan4r2-vim-9.0.1441/share/applications; \
   fi \
fi
make[1]: Leaving directory '/build/source/src'
/nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: eval: line 131: syntax error: unexpected end of file
```
