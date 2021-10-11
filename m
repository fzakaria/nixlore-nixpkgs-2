From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added support for TPM to OVMF
Date: Mon, 11 Oct 2021 20:04:50 +0000
Message-ID: <141236.rc726538038@nixpkgs.nixlore.dev>
In-Reply-To: <141236.rc726522406@nixpkgs.nixlore.dev>
References: <141236@nixpkgs.nixlore.dev> <141236.rc726522406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141236#discussion_r726538038
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20914,6 +20914,7 @@ with pkgs;
>    OVMF = callPackage ../applications/virtualization/OVMF { };
>    OVMF-CSM = OVMF.override { csmSupport = true; };
>    OVMF-secureBoot = OVMF.override { secureBoot = true; };
> +  OVMF-secureBootTpm = OVMF.override { secureBoot = true; tpmSupport = true; };

BTW, for `OVMFFull`, here is the patch:

```patch
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e9edb67edb..09a22bf24d4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -615,6 +615,8 @@ mapAliases ({
   osquery = throw "osquery has been removed."; # added 2019-11-24
   osxfuse = macfuse-stubs; # added 2021-03-20
   otter-browser = throw "otter-browser has been removed from nixpkgs, as it was unmaintained"; # added 2020-02-02
+  OVMF-CSM = throw "OVMF-CSM has been removed in favor of OVMFFull"; # added 2021-10-11
+  OVMF-secureBoot = throw "OVMF-secureBoot has been removed in favor of OVMFFull"; # added 2021-10-11
   owncloudclient = owncloud-client;  # added 2016-08
   ocz-ssd-guru = throw "ocz-ssd-guru has been removed due to there being no source available"; # added 2021-07-12
   p11_kit = p11-kit; # added 2018-02-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1d4d2c2e27..83ef4fb4bea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20912,9 +20912,12 @@ with pkgs;
   qboot = pkgsi686Linux.callPackage ../applications/virtualization/qboot { };
 
   OVMF = callPackage ../applications/virtualization/OVMF { };
-  OVMF-CSM = OVMF.override { csmSupport = true; };
-  OVMF-secureBoot = OVMF.override { secureBoot = true; };
-  OVMF-secureBootTpm = OVMF.override { secureBoot = true; tpmSupport = true; };
+  OVMFFull = callPackage ../applications/virtualization/OVMF {
+    secureBoot = true;
+    csmSupport = true;
+    httpSupport = true;
+    tpmSupport = true;
+  };
 
   seabios = callPackage ../applications/virtualization/seabios { };
 
```

Not using `override` to avoid this issue here (so this makes it easier to someone to override OVMF to disable CSM support for example): https://github.com/NixOS/nixpkgs/pull/141115#issuecomment-939341737
