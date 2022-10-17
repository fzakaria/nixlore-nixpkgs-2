From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: 1.30.1 -> 1.32.0
Date: Mon, 17 Oct 2022 12:05:07 +0000
Message-ID: <185813.c1280751827@nixpkgs.nixlore.dev>
In-Reply-To: <185813@nixpkgs.nixlore.dev>
References: <185813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185813#issuecomment-1280751827
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with this change on top, latest version 1.32.1 builds and runs fine

```
diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
index 7266ebde10f..391455b4b9b 100644
--- a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
@@ -50,13 +50,13 @@ let
   };
 in nodePackages.deltachat-desktop.override rec {
   pname = "deltachat-desktop";
-  version = "1.32.0";
+  version = "1.32.1";
 
   src = fetchFromGitHub {
     owner = "deltachat";
     repo = "deltachat-desktop";
     rev = "v${version}";
-    hash = "sha256-5eau6CLgze13rc1+fhNgdy/NEbEHBKf5/xd5K+zb4Co=";
+    hash = "sha256-DklrTMnubVSkD1wfJzPRqWsVZy65kG7EuvRVRYcCUAI=";
   };
 
   nativeBuildInputs = [
```

I tried to port it without the fix, and can't get it to work...
