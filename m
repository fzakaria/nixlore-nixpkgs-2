From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-confinement: use /var/empty as chroot mountpoint
Date: Thu, 31 Dec 2020 14:09:32 +0000
Message-ID: <108028.c752967901@nixpkgs.nixlore.dev>
In-Reply-To: <108028@nixpkgs.nixlore.dev>
References: <108028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108028#issuecomment-752967901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--- /nix/store/nfyjixayfsfrr79gx7drijlvkfbvx7db-nixos-test-driver-systemd-confinement/test-script       2020-12-31 11:21:39.900680 +0000
+++ /nix/store/nfyjixayfsfrr79gx7drijlvkfbvx7db-nixos-test-driver-systemd-confinement/test-script       2020-12-31 11:21:40.426911 +0000
@@ -13,11 +13,12 @@
         "chroot-exec ls -l /etc",
         "chroot-exec ls -l /run",
         "chroot-exec chown 65534 /bin",
     )
     machine.succeed(
-        'test "$(chroot-exec id -u)" = 0', "chroot-exec chown 0 /bin",
+        'test "$(chroot-exec id -u)" = 0',
+        "chroot-exec chown 0 /bin",
     )
```
