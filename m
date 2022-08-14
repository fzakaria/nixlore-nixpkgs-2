From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Sun, 14 Aug 2022 14:07:27 +0000
Message-ID: <186548.r1072088440@nixpkgs.nixlore.dev>
In-Reply-To: <186548@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#pullrequestreview-1072088440
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Testing procedure

1. Checked out the PR branch.

2. Added a package for testing wrapOBS with plugins:
  ```patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc3dd0f3b6c..5b4e4479c2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29601,6 +29601,14 @@ with pkgs;
   };
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins {});
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix {};
+  obs-test = wrapOBS.override { obs-studio = obs-studio; } {
+          plugins = [
+            obs-studio-plugins.obs-gstreamer
+            obs-studio-plugins.obs-pipewire-audio-capture
+            obs-studio-plugins.obs-vkcapture
+            obs-studio-plugins.wlrobs
+          ];
+        };

   obsidian = callPackage ../applications/misc/obsidian { };
```

3. Built it with `nix-build -A obs-test`

4. Ran OBS with `./result/bin/obs`

#### Execution results

OBS works like a charm, instead of the double free crash at exiting I see a lots of new message in stdout from `Freeing OBS context data` to `Number of memory leaks: 0`. Exit code is 0.

#### Inspection

I can see that in the generated wrapper, we're using a new derivation created using `lndir`.
