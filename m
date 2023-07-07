From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Fri, 07 Jul 2023 14:29:08 +0000
Message-ID: <241458.c1625499730@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#issuecomment-1625499730
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index 48263c1f309..913b95fc8ef 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -55,12 +55,12 @@ let
           self.time-machine
         ];
       });
-      poetry-plugin-export = super.poetry-plugin-export.overridePythonAttrs(old: {
+      poetry-plugin-export = super.poetry-plugin-export.overridePythonAttrs(old: rec {
         version = "1.4.0";
         src = fetchFromGitHub {
           owner = "python-poetry";
           repo = old.pname;
-          rev = "refs/tags/${old.version}";
+          rev = "refs/tags/${version}";
           hash = "sha256-okI91Z9u5w7IHpPb9jL4Hb8+MkYJEF2qm0mqqCdyKbk=";
         };
       });
```

Is probably what was intended here?
