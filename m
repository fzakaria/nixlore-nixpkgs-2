From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.stable: 455.45.01 -> 460.32.03
Date: Mon, 11 Jan 2021 15:25:52 +0000
Message-ID: <108795.c758022251@nixpkgs.nixlore.dev>
In-Reply-To: <108795@nixpkgs.nixlore.dev>
References: <108795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108795#issuecomment-758022251
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm it working corresponding nvidia-settings version. Had it in a local branch and on my machine for a few days.

```
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index a57611ecb1d..423ce85e8c4 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -24,8 +24,7 @@ rec {
     then generic {
       version = "460.32.03";
       sha256_64bit = "0qb0f8djys55b7qgvpbwafw5lkwvmcslqz3i2kr3jm354gy248ag";
-      settingsVersion = "460.27.04";
-      settingsSha256 = "1z9ibkhyjqzhhzi3gj88f5jlpc1d76jsncsy6wxpnbdbak8ljkw5";
+      settingsSha256 = "dKBYoxbiMxWnB78VHo4gLLl5510zXBaO6S34RzTg01U=";
       persistencedSha256 = "36sM+djZmv77lGe7cdZ5tppzgkQD4IA0FJgCGsdZRI8=";
     }
     else legacy_390;
```

There is a warning in `dmesg` when starting nvidia-settings, but it works. This might be a bug in nvidia-settings
```
[162443.410254] NVRM: API mismatch: the client has the version 440.82, but
                NVRM: this kernel module has the version 460.32.03.  Please
                NVRM: make sure that this kernel module and all NVIDIA driver
                NVRM: components have the same version.

```
