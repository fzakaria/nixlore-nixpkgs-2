From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 05:19:30 +0000
Message-ID: <144808.c962397158@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962397158
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably not a bug in nix, but one difference that we have when building with `nixpkgs-review` vs `nix-build` is that on `nix-build` we are on a git repository (that is, nixpkgs), while `nixpkgs-review` we are on a non git repository.
> 
> So maybe this is the issue.

I tried this to validate my hypothesis:

```diff
diff --git a/pkgs/development/tools/git-aggregator/default.nix b/pkgs/development/tools/git-aggregator/default.nix
index 689a5019f73..fd9ce341485 100644
--- a/pkgs/development/tools/git-aggregator/default.nix
+++ b/pkgs/development/tools/git-aggregator/default.nix
@@ -1,12 +1,16 @@
-{ lib, git, python3Packages }:
+{ lib, git, python3Packages, fetchFromGitHub }:

 python3Packages.buildPythonApplication rec {
   pname = "git-aggregator";
   version = "2.1.0";

-  src = python3Packages.fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-79xNPzYP1j71sU5wZM5e2xTqQExqQEdxXPxbk4T/Scw=";
+  src = fetchFromGitHub {
+    owner = "acsone";
+    repo = "git-aggregator";
+    rev = version;
+    sha256 = "sha256-AzqhZZixYrUNtM6ONO4y3RFBmxtiaJZfpqLagyAne4k=";
+    leaveDotGit = true;
   };

   nativeBuildInputs = with python3Packages; [
```

But sadly still doesn't work. At least the errors now are consistent.

I think we will really end up needing to disable the tests.
