From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Mon, 08 Aug 2022 17:48:41 +0000
Message-ID: <130835.c1208424648@nixpkgs.nixlore.dev>
In-Reply-To: <130835@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#issuecomment-1208424648
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current commit works with:

$XDG_CONFIG_HOME/diffsitter.json5
```json
{
  "formatting": {
    "addition": {
      "highlight": null,
      "regular-foreground": "green",
      "emphasized-foreground": "green",
      "bold": true,
      "underline": false,
      "prefix": "+ "
    },
    "deletion": {
      "highlight": null,
      "regular-foreground": "red",
      "emphasized-foreground": "red",
      "bold": true,
      "underline": false,
      "prefix": "- "
    }
  },
  "grammar": {
    "dylib-overrides": {
      "rust": "/nix/store/y9vnc1cxpfqsbpwvzird70sr1ji18y2y-tree-sitter-rust-grammar-0.20.6/parser"
    },
    "file-associations": {
      "rs": "rust"
    }
  },
  "input-processing": {
    "split-graphemes": true
  },
  "fallback-cmd": null
}
```

```sh
~/nixpkgs/result/bin/diffsitter -c $XDG_CONFIG_HOME/diffsitter.json5 build.rs build2.rs
```

Now diffsitter expect to find `libtree-sitter-rust.so`. I wonder if it's a tree-sitter naming convention, while nixpkgs use `[...]/parser`.

And if `tree-sitter.*` should be changed to use the same convention.
