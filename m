From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Fri, 19 Feb 2021 01:20:43 +0000
Message-ID: <112891.c781747550@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-781747550
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply this patch to your `nixpkgs` checkout:
```patch
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 936077b9df1..f4a99eca7dd 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -169,4 +169,5 @@ exec {logOutFd}>&- {logErrFd}>&-
 echo "starting systemd..."
 PATH=/run/current-system/systemd/lib/systemd:@fsPackagesPath@ \
     LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive \
+    SYSTEMD_UNIT_PATH=/cust: \
     exec @systemdExecutable@
```

Build a VM image against your `nixpkgs` checkout and boot it. From here you can place `.service` files in `/cust` and they'll be accessible after `systemctl daemon-reload`:
```
[root@nixos:~]# systemctl cat test.service 
# /cust/test.service
[Unit]
Description=example systemd service unit file.

[Service]
ExecStart=/bin/sh /example.sh

[Install]
WantedBy=multi-user.target
```

If I were to make a PR out of this does anyone have any specific requests? Seems pretty straight forward...
