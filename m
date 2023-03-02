From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Thu, 02 Mar 2023 17:45:06 +0000
Message-ID: <218171.c1452267817@nixpkgs.nixlore.dev>
In-Reply-To: <218171@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#issuecomment-1452267817
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow this variant? :)
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05ffb5c2b6e..c0defe20723 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7742,8 +7742,10 @@ with pkgs;
   git-latexdiff = callPackage ../tools/typesetting/git-latexdiff { };

   gitea = callPackage ../applications/version-management/gitea { };
+  giteaNginx = callPackage ../applications/version-management/gitea { withPreCompress = true; };

   forgejo = callPackage ../applications/version-management/forgejo {};
+  forgejoNginx = callPackage ../applications/version-management/forgejo { withPreCompress = true; };

   gokart = callPackage ../development/tools/gokart { };

```
