From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 17:32:32 +0000
Message-ID: <179467.rc910232370@nixpkgs.nixlore.dev>
In-Reply-To: <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r910232370
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/fastly/cli/pkg/revision.AppVersion=v${version}"
> +    "-X github.com/fastly/cli/pkg/revision.Environment=release"
> +  ];
> +  preBuild = ''
> +    ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"
> +    ldflags+=" -X 'github.com/fastly/cli/pkg/revision.GoVersion=$(go version)'"

Upstream's HEAD has a fix for `GoVersion` handling introduced in https://github.com/fastly/cli/commit/8ef2fd9837f319515611cf03e1c48d27a9f091e7.

In the next release, you can eliminate running `go version` and passing the output in favor of passing `GoHostOS` and `GoHostArch` in ldflags and letting it render a proper version. 

```
{lib, fetchFromGithub, [...], go} : 


[...]


ldflags = [
  ...
  "-X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOOS}"
  "-X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOARCH}"
];

```




```
diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
index 1a376271d18..2028f3f9bcf 100644
--- a/pkgs/misc/fastly/default.nix
+++ b/pkgs/misc/fastly/default.nix
@@ -1,14 +1,14 @@
-{ lib, fetchFromGitHub, installShellFiles, buildGoModule }:
+{ lib, fetchFromGitHub, installShellFiles, buildGoModule, go }:

 buildGoModule rec {
   pname = "fastly";
-  version = "3.1.0";
+  version = "HEAD";

   src = fetchFromGitHub {
     owner = "fastly";
     repo = "cli";
-    rev = "v${version}";
-    sha256 = "sha256-Su4ZwiuI+pMoLAGhc3dWcwgcfwe5cZGTg8kEnpM4JbA=";
+    rev = "HEAD";
+    sha256 = "sha256-hVcL7kK+UL3HCrtHU4Jq16DcItWBBo4dnhy7PzNrD+I=";
     # The git commit is part of the `fastly version` original output;
     # leave that output the same in nixpkgs. Use the `.git` directory
     # to retrieve the commit SHA, and remove the directory afterwards,
@@ -34,10 +34,11 @@ buildGoModule rec {
     "-w"
     "-X github.com/fastly/cli/pkg/revision.AppVersion=v${version}"
     "-X github.com/fastly/cli/pkg/revision.Environment=release"
+    "-X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOOS}"
+    "-X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOARCH}"
   ];
   preBuild = ''
     ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"
-    ldflags+=" -X 'github.com/fastly/cli/pkg/revision.GoVersion=$(go version)'"
   '';

   postInstall = ''
```

```
% nix run .#fastly -- version
[...]
Fastly CLI version vHEAD (5b0d8ee)
Built with go version go1.17.11 linux/amd64
```
