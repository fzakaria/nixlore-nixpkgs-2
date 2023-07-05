From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: 12.5 -> 12.5.1
Date: Wed, 05 Jul 2023 14:52:09 +0000
Message-ID: <241626.c1621926425@nixpkgs.nixlore.dev>
In-Reply-To: <241626@nixpkgs.nixlore.dev>
References: <241626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241626#issuecomment-1621926425
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@panicgh I think we should add the GitHub release archive as an additional source, since they have switched to the "normal" version number for the tags:
```diff
diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
index 84ddc3e7584..b8815cbf141 100644
--- a/pkgs/applications/networking/browsers/mullvad-browser/default.nix
+++ b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
@@ -82,7 +82,10 @@ let
 
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://cdn.mullvad.net/browser/${version}/mullvad-browser-linux64-${version}_ALL.tar.xz";
+      urls = [
+        "https://cdn.mullvad.net/browser/${version}/mullvad-browser-linux64-${version}_ALL.tar.xz"
+        "https://github.com/mullvad/mullvad-browser/releases/download/${version}/mullvad-browser-linux64-${version}_ALL.tar.xz"
+      ];
       hash = "sha256-yG22oyTDb7i1OnM7L9uOSaMhDytONAxE68Tg5XQSYq4=";
     };
   };
```

I'd suggest we do that with the next version update. I just wanted to let you know so if you're faster with the PR again you can apply those changes as well. I'm not currently aware of any other mirrors.
