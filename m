From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.16.1 -> 1.16.3, python3Packages.tika-client: 0.1.0 -> 0.1.1
Date: Thu, 22 Jun 2023 20:56:28 +0000
Message-ID: <239239.rc1239023568@nixpkgs.nixlore.dev>
In-Reply-To: <239239.patch.8ae2739959c5@nixpkgs.nixlore.dev>
References: <239239@nixpkgs.nixlore.dev> <239239.patch.8ae2739959c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239239#discussion_r1239023568
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix

Would you mind limiting the platforms via
```patch
diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index 4c3f861b2bd..1993a2895e3 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -288,6 +288,7 @@ python.pkgs.buildPythonApplication rec {
     homepage = "https://docs.paperless-ngx.com/";
     changelog = "https://github.com/paperless-ngx/paperless-ngx/releases/tag/v${version}";
     license = licenses.gpl3Only;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ lukegb gador erikarvstedt ];
   };
 }
```

Preferably in an additional commit :)

Nobody picked up on the build issues on `darwin` in the meantime, and upstream does not seem to officially support `darwin` anyway.
Previously: https://github.com/NixOS/nixpkgs/pull/229923#discussion_r1186040499
