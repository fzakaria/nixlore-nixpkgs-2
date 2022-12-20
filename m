From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/git: move include/includeIf to bottom, allow adding subcontent for includes via _content
Date: Tue, 20 Dec 2022 23:47:30 +0000
Message-ID: <207060.patch.0a6611ddabbd@nixpkgs.nixlore.dev>
In-Reply-To: <207060@nixpkgs.nixlore.dev>
References: <207060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207060/commits/0a6611ddabbd5280f0f8a5544fcb1ed225eeb78f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows setting config like so

```nix
    config = {
      push = {
        default = "simple";
      };

      includeIf."gitdir:~/work" = {
        path = "~/work/.gitconfig";
        _content = {
          init.defaultBranch = "trunk";
        };
      };
    };
```

to generate a gitconfig that looks like this

```ini
[push]
	default = simple

[includeIf "gitdir:~/work"]
	path = ~/work/.gitconfig

[init]
	defaultBranch = trunk
```

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/programs/git.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index acff5dfdd888..c465ebd3151c 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -49,7 +49,22 @@ in
     (mkIf cfg.enable {
       environment.systemPackages = [ cfg.package ];
       environment.etc.gitconfig = mkIf (cfg.config != {}) {
-        text = generators.toGitINI cfg.config;
+        text =
+        let
+          # this is a function that takes a set of includes { includeIf."gitdir:~/path" = { path = ...; _content = {}; } }
+          # optionally with a _content subattribute and returns a list
+          # that contains each individual include statement and (if _content was set) the value of _content merged into
+          flatGit = f: flatten (mapAttrsToList (type: s: mapAttrsToList (key: value: { "${type}"."${key}" = (removeAttrs value [ "_content" ]); } // (if value ? "_content" then value._content else {})) s) f);
+        in
+          (
+            # filter out all the rules that aren't includes, make an ini
+            generators.toGitINI (filterAttrs (type: _: type != "include" && type != "includeIf") cfg.config)
+          ) + "\n" +
+          (
+            # iterate over all includes, runs the flatGit function over each include individually
+            # and turn each into it's own ini then concat the whole thing
+            concatMapStringsSep "\n" generators.toGitINI (flatGit (filterAttrs (type: _: type == "include" || type == "includeIf") cfg.config))
+          );
       };
     })
     (mkIf (cfg.enable && cfg.lfs.enable) {
