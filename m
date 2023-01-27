From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.0.2 -> 4.1.0
Date: Fri, 27 Jan 2023 18:21:07 +0000
Message-ID: <212316.c1406913655@nixpkgs.nixlore.dev>
In-Reply-To: <212316@nixpkgs.nixlore.dev>
References: <212316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212316#issuecomment-1406913655
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen i have several custom patches.

> Could you just push it to a git remote where I can pull from? E.g. your Nixpkgs fork on GitHub?

Here - https://github.com/Izorkin/nixpkgs/tree/local-01

In the current patch, you can delete these lines and correct the changes manually:
```diff
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index a0b6e33458e..8a46696f550 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -2,10 +2,10 @@
 { fetchgit, applyPatches }: let
   src = fetchgit {
     url = "https://github.com/mastodon/mastodon.git";
-    rev = "v4.1.0rc1";
-    sha256 = "07585l6sddddvkg5glqqczkzwhhwydyyhnw66c6gd4y769hd4628";
+    rev = "v4.1.0rc2";
+    sha256 = "sha256-FHk6HAKHXq9thIW8zrEhtfCp6feqm6jjebwd9ykrz3A=";
   };
 in applyPatches {
   inherit src;
-  patches = [ ./max_status_lenght.patch ./timeout.patch ./23252.patch ];
+  patches = [ ./max_status_lenght.patch ./timeout.patch ];
 }

```
