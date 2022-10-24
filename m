From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between pandoc-crossref and haskell-language-server (libHShaddock)
Date: Mon, 24 Oct 2022 23:25:11 +0000
Message-ID: <197389.c1289773677@nixpkgs.nixlore.dev>
In-Reply-To: <197389@nixpkgs.nixlore.dev>
References: <197389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197389#issuecomment-1289773677
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I found the culprit:
```
❯ nix-diff /nix/store/ia75a2kciqf0sr0zhf5zkx89g7jdxbpq-haddock-library-1.10.0 /nix/store/2czj08dmx4ln828jm886vqi196a3ifll-haddock-library-1.10.0
- /nix/store/ia75a2kciqf0sr0zhf5zkx89g7jdxbpq-haddock-library-1.10.0:{out}
+ /nix/store/2czj08dmx4ln828jm886vqi196a3ifll-haddock-library-1.10.0:{out}
• The input derivation named `tree-diff-0.2.2` differs
  - /nix/store/n5r68qm0a6ax15g98phz06ny43vyrpd5-tree-diff-0.2.2.drv:{out}
  + /nix/store/gkb6n0p8jz0200s1vqdjb96843rr9z0l-tree-diff-0.2.2.drv:{out}
  • The input derivation named `trifecta-2.1.2` differs
    - /nix/store/al4529l0fnlcl372pypyrdqp4z4wyjrl-trifecta-2.1.2.drv:{out}
    + /nix/store/90rzbba7as9sngcpfch71lvxd6x2lavj-trifecta-2.1.2.drv:{out}
    • The input derivation named `prettyprinter-ansi-terminal-1.1.3` differs
      - /nix/store/2825xljc4m29i77iyky7g4kzbp0dfm9k-prettyprinter-ansi-terminal-1.1.3.drv:{out}
      + /nix/store/k8apsjs29n52wscfmzin6fdpnqfb9540-prettyprinter-ansi-terminal-1.1.3.drv:{out}
      • The input derivation named `doctest-0.18.2` differs
        - /nix/store/5vdlrh6kr6g9wbkdsk05lpjapnnsqzxz-doctest-0.18.2.drv:{out}
        + /nix/store/md8cljrqnz0vx5hz7n7if221fdaki20j-doctest-0.18.2.drv:{out}
        • The input derivation named `ghc-paths-0.1.0.12` differs
          - /nix/store/3k9k5mbjw2kay0cyiyi9b555dqrnrq0a-ghc-paths-0.1.0.12.drv:{out}
          + /nix/store/spkba0r69r9cgldzz9fyzpyv7ar02w4s-ghc-paths-0.1.0.12.drv:{out}
          • The set of input derivation names do not match:
              - Cabal-3.6.3.0
          • The environments do not match:
              nativeBuildInputs=''
              /nix/store/dkx556v7h19hnhdj55vj6d449jra3nrw-ghc-9.0.2 /nix/store/gffw4l741fqp6shayrw4966lic13p1bz-remove-references-to  /nix/store/awnb28mygayyzcmb3v6z0zdjfy0gljyq-Cabal-3.6.3.0    
          ''
        • Skipping environment comparison
      • Skipping environment comparison
    • Skipping environment comparison
  • Skipping environment comparison
• Skipping environment comparison
```
This is caused by this override:

https://github.com/NixOS/nixpkgs/blob/743264a9cd2818b33a82e1d41b606dc753f34222/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix#L105

I knew that `overrideScope` can be a dangerous tool, I didn’t know how dangerous. I need to think about how to fix this without causing other issues.
