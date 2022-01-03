From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.minio: init at 1.2.0
Date: Mon, 03 Jan 2022 14:51:04 +0000
Message-ID: <153296.c1004144356@nixpkgs.nixlore.dev>
In-Reply-To: <153296@nixpkgs.nixlore.dev>
References: <153296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153296#issuecomment-1004144356
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling CGO would resolve this, upstream has it disabled it their goreleaser config.

We could probably just disable CGO for all of the providers, I don't think it would cause any problems. I'll take a look at it tomorrow.

```diff
diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 5a546851caa..7b8c13c528a 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -21,6 +21,8 @@ let
       deleteVendor = data.deleteVendor or false;
       proxyVendor = data.proxyVendor or false;
 
+      CGO_ENABLED = 0;
+
       # Terraform allow checking the provider versions, but this breaks
       # if the versions are not provided via file paths.
       postBuild = "mv $NIX_BUILD_TOP/go/bin/${data.repo}{,_v${data.version}}";
```

PR: https://github.com/NixOS/nixpkgs/pull/153345
