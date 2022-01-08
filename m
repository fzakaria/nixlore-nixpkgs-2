From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mercurial: 5.9.3 -> 6.0.1, enable check phase
Date: Sat, 08 Jan 2022 09:51:54 +0000
Message-ID: <146451.c1007938661@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451#issuecomment-1007938661
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My working wariant:
```
diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index c3c04da3a69..bab027ffa09 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -77,6 +77,8 @@ let
       # tests enforcing "/usr/bin/env" shebangs, which are patched for nix
       test-run-tests.t
       test-check-shbang.t
+      test-remotefilelog-permissions.t
+      test-issue6528.t
       EOF

       # extended timeout necessary for tests to pass on the busy CI workers
```
Skip this test - `test-remotefilelog-permissions.t` and `test-issue6528.t`
