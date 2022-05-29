From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc_multi: match output ordering of glibc
Date: Sun, 29 May 2022 15:44:36 +0000
Message-ID: <175305.c1140474648@nixpkgs.nixlore.dev>
In-Reply-To: <175305@nixpkgs.nixlore.dev>
References: <175305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175305#issuecomment-1140474648
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, where does it differ?  Over longer term, perhaps we should fix that for better uniformity?

Quick try on master:
```
nix-repl> toString stdenv.cc.libc              
"/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210"

nix-repl> toString (lib.getLib stdenv.cc.libc)
"/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210"
```
