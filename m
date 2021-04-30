From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Fri, 30 Apr 2021 18:49:41 +0000
Message-ID: <109561.c830298848@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-830298848
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think so, I need to rebase and bump to 0.3.11, I can do that and resolve the TLS/private key issue (remove it) later this week if there are no more comments.

As a positive comment, at my very small familyserver I've replaced `matrix-synapse` with `matrix-dendrite` from your branch running at `0.3.11`.

Thanks a lot for your work!

```
diff --git a/pkgs/servers/matrix-dendrite/default.nix b/pkgs/servers/matrix-dendrite/default.nix
index a1e325b8e1c..708a1e6f65e 100644
--- a/pkgs/servers/matrix-dendrite/default.nix
+++ b/pkgs/servers/matrix-dendrite/default.nix
@@ -2,16 +2,16 @@

 buildGoModule rec {
   pname = "matrix-dendrite";
-  version = "0.3.9";
+  version = "0.3.11";

   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "dendrite";
     rev = "v${version}";
-    sha256 = "cJDUuQyX4JdAA/BBbnjU4h6NGs0HDTOwClTYzT/6TOQ=";
+    sha256 = "15xqd4yhsnnpz5n90fbny9i8lp7ki2z3fbpbd8cvsp49347rm483";
   };

-  vendorSha256 = "Fk9DxEAoyAK9hOchFjF3vn0SLEXUGhWUO4GmpTbOjPM=";
+  vendorSha256 = "1l1wydvi0yalas79cvhrqg563cvs57hg9rv6qnkw879r6smb2x1n";

   meta = with lib; {
     homepage = "https://matrix.org";
```
