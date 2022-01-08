From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Sat, 08 Jan 2022 13:05:42 +0000
Message-ID: <147786.c1007986340@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-1007986340
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try replacing the contents of ``service.patch`` with
```diff
diff --git a/data/asusd.service b/data/asusd.service
index 9f0ee84..8b5d466 100644
--- a/data/asusd.service
+++ b/data/asusd.service
@@ -1,16 +1,18 @@
 [Unit]
 Description=ASUS Notebook Control
-StartLimitInterval=200
+StartLimitInterval=0
 StartLimitBurst=2
 Before=multi-user.target
+After=supergfxd.service
+Requires=supergfxd.service
 
 [Service]
 Environment=IS_SERVICE=1
-ExecStartPre=/bin/sleep 2
 ExecStart=/usr/bin/asusd
+StateDirectory=asusd
 Restart=on-failure
 Restart=always
-RestartSec=1
+RestartSec=4
 Type=dbus
 BusName=org.asuslinux.Daemon
 SELinuxContext=system_u:system_r:unconfined_t:s0
```

I have it working with this.
