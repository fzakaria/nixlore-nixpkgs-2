From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 13.0.1 -> 13.1.0
Date: Mon, 29 Jun 2020 08:32:47 +0000
Message-ID: <91239.c651015583@nixpkgs.nixlore.dev>
In-Reply-To: <91239@nixpkgs.nixlore.dev>
References: <91239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91239#issuecomment-651015583
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here are all the files in the bin/ folder:
```
gitlab-runner  gitlab-runner-helper  hello  helper-images  pull-images-for-tests  sleep  test_executor  update-feature-flags-docs
```
Which ones do we need?

By changing the package to:

```diff
diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
index b788e70a4de..73e5f455802 100644
--- a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
@@ -17,6 +17,7 @@ buildGoPackage rec {
   inherit version;
   pname = "gitlab-runner";
   goPackagePath = "gitlab.com/gitlab-org/gitlab-runner";
+  subPackages = [ "." ];
   commonPackagePath = "${goPackagePath}/common";
   buildFlagsArray = ''
     -ldflags=
```

=>

```
gitlab-runner  hello  helper-images
```
