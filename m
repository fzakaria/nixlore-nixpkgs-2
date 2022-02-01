From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `.../vim-plugins/update.py` sometimes changes hash and nothing else
Date: Tue, 01 Feb 2022 00:22:18 +0000
Message-ID: <157609.c1026345757@nixpkgs.nixlore.dev>
In-Reply-To: <157609@nixpkgs.nixlore.dev>
References: <157609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157609#issuecomment-1026345757
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto, running it several times in a row always produces the diff above (i.e., the hash doesn't bounce back and forth between the two).

```console
❯ env GITHUB_API_TOKEN=[token] ./pkgs/misc/vim-plugins/update.py --no-commit
977 plugins were checked
updated /Users/malo/Code/nixpkgs/pkgs/misc/vim-plugins/generated.nix

❯ git diff | cat
diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 09fe8819a5d..de95c8d969a 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -7680,7 +7680,7 @@ final: prev:
       owner = "flazz";
       repo = "vim-colorschemes";
       rev = "fd8f122cef604330c96a6a6e434682dbdfb878c9";
-      sha256 = "1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416";
+      sha256 = "0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5";
     };
     meta.homepage = "https://github.com/flazz/vim-colorschemes/";
   };

❯ env GITHUB_API_TOKEN=[token] ./pkgs/misc/vim-plugins/update.py --no-commit
warning: Git tree '/Users/malo/.config/nixpkgs' is dirty
977 plugins were checked
updated /Users/malo/Code/nixpkgs/pkgs/misc/vim-plugins/generated.nix

❯ git diff | cat
diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 09fe8819a5d..de95c8d969a 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -7680,7 +7680,7 @@ final: prev:
       owner = "flazz";
       repo = "vim-colorschemes";
       rev = "fd8f122cef604330c96a6a6e434682dbdfb878c9";
-      sha256 = "1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416";
+      sha256 = "0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5";
     };
     meta.homepage = "https://github.com/flazz/vim-colorschemes/";
   };
```

Removing `~/.cache/vim-plugin-cache.json` doesn't seem to make a difference.

```console
❯ rm ~/.cache/vim-plugin-cache.json 

❯ git rhard
HEAD is now at 5f586a1db04 vimPlugins.galaxyline-nvim: Switch to actively developed fork

❯ env GITHUB_API_TOKEN=[token] ./pkgs/misc/vim-plugins/update.py --no-commit
[...]
977 plugins were checked
updated /Users/malo/Code/nixpkgs/pkgs/misc/vim-plugins/generated.nix

❯ git diff | cat
diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 09fe8819a5d..de95c8d969a 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -7680,7 +7680,7 @@ final: prev:
       owner = "flazz";
       repo = "vim-colorschemes";
       rev = "fd8f122cef604330c96a6a6e434682dbdfb878c9";
-      sha256 = "1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416";
+      sha256 = "0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5";
     };
     meta.homepage = "https://github.com/flazz/vim-colorschemes/";
   };
```
