From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 01 Jun 2022 04:20:31 +0000
Message-ID: <168413.c1143100848@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1143100848
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh jesus, the bootstrap paradox of `file` needing `file` is fun.

We'll resolve this, but honestly I might rewrite `magiccmd` ( the reason
`file` is needed ) to use `read` to check file magic to avoid this whole
mess:
```
# Test if a file is an AR archive.
 function isAR() {
   local fn="$1"
   local fd
   local magic
   exec {fd}<"$fn"
   # In Zsh `read -k NUM' behaves like Bash's `read -n NUM'.
   if test "${ZSH_VERSION+set}" = set; then
     read -r -k 7 -u "$fd" magic
   else
     read -r -n 7 -u "$fd" magic
   fi
   read -r -n 7 -u "$fd" magic
   exec {fd}<&-
   # First seven characters should be "!<arch>"
   if test "$magic" = $'\041\074arch\076'; then return 0; else return 1; fi
 }
```
