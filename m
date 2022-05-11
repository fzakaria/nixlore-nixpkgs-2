From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't allow user paths in `linkFarm`
Date: Wed, 11 May 2022 13:43:58 +0000
Message-ID: <172569.patch.769e55812647@nixpkgs.nixlore.dev>
In-Reply-To: <172569@nixpkgs.nixlore.dev>
References: <172569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172569/commits/769e558126474ac87ffe438ec76cb3ffecac1c86
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
let pkgs = import ./. {}; in
pkgs.linkFarm "test" [
  { name = "foo"; path = ./README.md; }
]
```

The nix code above generates this result: (`nix build -f test.nix`)

```
lrwxrwxrwx 1 root root 31 Jan  1  1970 /nix/store/98mdz626n99w0467q4r203q154bnnli9-test/foo -> /home/juloo/w/nixpkgs/README.md
```

I have been living with such derivations for a while before noticing the hard way. With this patch, this is now an error:

```
error: path '/home/juloo/w/nixpkgs/README.md' is not in the Nix store

       at /home/juloo/w/nixpkgs/pkgs/build-support/trivial-builders.nix:480:39:

          479|           mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
          480|           ln -s ${lib.escapeShellArg (builtins.storePath x.path)} ${lib.escapeShellArg x.na
me}
             |                                       ^
          481|       '') entries}
(use '--show-trace' to show detailed location information)
```

I realise this might be a breaking change, I can think of other solutions:

- Copy link destination to the store with `builtins.path`.
- Keep the error above but continue to allow absolute paths.
- Keep the old behavior but document it clearly. The current
  documentation almost sound like the paths would be copied to the store
  automatically.
---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index bd14971fe78b..87058967f73e 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -477,7 +477,7 @@ rec {
       cd $out
       ${lib.concatMapStrings (x: ''
           mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
-          ln -s ${lib.escapeShellArg x.path} ${lib.escapeShellArg x.name}
+          ln -s ${lib.escapeShellArg (builtins.storePath x.path)} ${lib.escapeShellArg x.name}
       '') entries}
     '';
 
