From: "meatballhat" <meatballhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Thu, 14 Sep 2023 11:13:08 +0000
Message-ID: <255009.rc1325791893@nixpkgs.nixlore.dev>
In-Reply-To: <255009.rc1325674299@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.rc1325674299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1325791893
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/yarn-hash.nix b/pkgs/servers/mastodon/yarn-hash.nix
> @@ -0,0 +1 @@
> +"sha256-e3rl/WuKXaUdeDEYvo1sSubuIwtBjkbguCYdAijwXOA="

> When I run the update script _within_ nixpkgs via `nix-shell ./maintainers/scripts/update.nix --argstr package mastodon` I also see this behavior 👍🏼 I'll update the `yarn-hash.nix` file accordingly.

I take this back. Running `nix-shell ./maintainers/scripts/update.nix --argstr package mastodon` does not work for me as-is.

  script output
```
Going to be running update for following packages:
 - mastodon-4.1.7

Press Enter key to continue...

Running update for:
 - mastodon-4.1.7: UPDATING ...
 - mastodon-4.1.7: ERROR

--- SHOWING ERROR LOG FOR mastodon-4.1.7 ----------------------

error: hash 'null' does not include a type, nor is the type otherwise known from context
(use '--show-trace' to show detailed location information)


--- SHOWING ERROR LOG FOR mastodon-4.1.7 ----------------------
The update script for mastodon-4.1.7 failed with exit code 1
```
  mastodon.log
```
error: hash 'null' does not include a type, nor is the type otherwise known from context
(use '--show-trace' to show detailed location information)
```
  git diff after script fail
```diff
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index e0920eadf5f2..ab279088ab4d 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -4,7 +4,7 @@
     owner = "mastodon";
     repo = "mastodon";
     rev = "v4.1.7";
-    hash = "sha256-afGv7/Cl7bxbHvLXrtpZPlG4oJeL7LgQQKXBBt3LRSo=";
+    hash = "null";
   };
 in applyPatches {
   inherit src;
```
If I modify `pkgs/servers/mastodon/update.sh` like this, I get a successful update:

  `pkgs/servers/mastodon/update.sh` diff
```diff
diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
index 1266770a4364..36669c2885cc 100755
--- a/pkgs/servers/mastodon/update.sh
+++ b/pkgs/servers/mastodon/update.sh
@@ -77,7 +77,7 @@ trap cleanup EXIT

 echo "Fetching source code $REVISION"
 JSON=$(nix-prefetch-github "$OWNER" "$REPO" --rev "$REVISION" 2> $WORK_DIR/nix-prefetch-git.out)
-HASH=$(echo "$JSON" | jq -r .hash)
+HASH=$(echo "$JSON" | jq -r .sha256)

 echo "Creating version.nix"
 echo "\"$VERSION\"" | sed 's/^"v/"/' > version.nix
@@ -89,7 +89,7 @@ cat > source.nix << EOF
     owner = "$OWNER";
     repo = "$REPO";
     rev = "$REVISION";
-    hash = "$HASH";
+    hash = "sha256-$HASH";
   };
 in applyPatches {
   inherit src;
```
