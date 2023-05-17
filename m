From: "Staberinde" <Staberinde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helmfile: set HELM_PLUGINS if pluginsDir is given
Date: Wed, 17 May 2023 00:06:13 +0000
Message-ID: <231312.c1550506440@nixpkgs.nixlore.dev>
In-Reply-To: <231312@nixpkgs.nixlore.dev>
References: <231312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231312#issuecomment-1550506440
X-GitHub-Login: Staberinde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this out locally via patching, I think there's one more piece missing to get this working out-of-the-box; something along the lines of:
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a46b6afe7f..25cc8732c54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38619,7 +38619,9 @@ with pkgs;

   helm = callPackage ../applications/audio/helm { };

-  helmfile = callPackage ../applications/networking/cluster/helmfile { };
+  helmfile = callPackage ../applications/networking/cluster/helmfile {
+    pluginsDir = kubernetes-helm.passthru.pluginsDir;
+  };

   helmsman = callPackage ../applications/networking/cluster/helmsman { };
```
