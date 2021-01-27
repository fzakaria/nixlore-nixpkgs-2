From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use python3 by default
Date: Wed, 27 Jan 2021 11:51:15 +0000
Message-ID: <107119.c768233862@nixpkgs.nixlore.dev>
In-Reply-To: <107119@nixpkgs.nixlore.dev>
References: <107119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107119#issuecomment-768233862
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess than it is good to go?

pygmentex works for me with this PR merged into unstable.
<pre>`
$ cat ../../shell.nix
{ nixpkgs ? import <nixpkgs> {} } :
let
  pkgs = import /alt/nixpkgs-channels {
    config.allowUnfree = true;
  };
in
pkgs.stdenv.mkDerivation {
  name = "my-texlive-env-0";
  buildInputs = with pkgs; [
    (texlive.combine {
      inherit (texlive)
        scheme-basic
        collection-langportuguese
        babel-portuges
        caption
        efbox
        fancyvrb
        framed
        latexmk
        lualatex-math
        luatexbase
        mdframed
        needspace
        newfloat
        pgf
        pygmentex
        selnolig
        unicode-math
        xcolor
        zref
      ;
    } )
  ];
}

$ nix-shell ../../shell.nix

$ ls -l _build/formatação.{snippets,pygmented}
ls: cannot access '_build/formatação.pygmented': No such file or directory
-rw-r--r-- 1 romildo romildo 1221 Jan 27 08:30 _build/formatação.snippets

$ readlink -f $(which pygmentex)
/nix/store/lgg0f0hy62f551illb7s8ziy07c32w99-texlive-combined-2020/bin/pygmentex

$ pygmentex -V
PygmenTeX version 0.10, (c) 2020 by José Romildo.

$ pygmentex _build/formatação.snippets

$ ls -l _build/formatação.{snippets,pygmented}
-rw-r--r-- 1 romildo romildo 14425 Jan 27 08:32 _build/formatação.pygmented
-rw-r--r-- 1 romildo romildo  1221 Jan 27 08:30 _build/formatação.snippets
`
</pre>

I was able to compile my document.
