From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2020.3.2 -> 2020.5.1
Date: Tue, 09 Jun 2020 10:44:03 +0000
Message-ID: <89907.c641205557@nixpkgs.nixlore.dev>
In-Reply-To: <89907@nixpkgs.nixlore.dev>
References: <89907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89907#issuecomment-641205557
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`deleteVendor` can be removed and `vendorSha256` can be set to `null`.

```diff
diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index 040ee54672d..5db0fb5b5bd 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -11,8 +11,7 @@ buildGoModule rec {
     sha256 = "0r1n3a8h8gyww4p2amb24jmp8zkyxy1ava3nbqgwlfjr3zagga00";
   };
 
-  vendorSha256 = "1w93s5vp31rmnwchrq1875wx6nppw2rmqcp3adjsrahqpjfaax02";
-  deleteVendor = true;
+  vendorSha256 = null;
 
   buildFlagsArray = "-ldflags=-X main.Version=${version}";
 
```

Edit: Probably easier to open another PR.
