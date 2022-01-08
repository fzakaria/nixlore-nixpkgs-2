From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Sat, 08 Jan 2022 22:45:34 +0000
Message-ID: <147786.c1008169099@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-1008169099
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find a good way to separate supergfxd and asusd unfortunately, but I fixed a couple issues in this patch.
You should just be able to ``git apply`` this right onto your nixpkgs fork.
[lol.patch.txt](https://github.com/NixOS/nixpkgs/files/7834131/lol.patch.txt)
```diff
diff --git a/pkgs/tools/misc/asusctl/default.nix b/pkgs/tools/misc/asusctl/default.nix
index b44af812..ac8dc453 100644
--- a/pkgs/tools/misc/asusctl/default.nix
+++ b/pkgs/tools/misc/asusctl/default.nix
@@ -29,8 +29,8 @@ rustPlatform.buildRustPackage rec {
     for file in data/*.service; do
       substituteInPlace $file \
         --replace /usr/bin/sleep ${coreutils}/bin/sleep \
-        --replace /bin/sleep ${coreutils}/bin/sleep \
-        --replace /bin/mkdir ${coreutils}/bin/mkdir \
+        --replace =/bin/sleep =${coreutils}/bin/sleep \
+        --replace =/bin/mkdir =${coreutils}/bin/mkdir \
         --replace /usr/bin $out/bin
     done

diff --git a/pkgs/tools/misc/asusctl/service.patch b/pkgs/tools/misc/asusctl/service.patch
index 7fd232d5..cc113539 100644
--- a/pkgs/tools/misc/asusctl/service.patch
+++ b/pkgs/tools/misc/asusctl/service.patch
@@ -1,9 +1,12 @@
 diff --git a/data/asusd.service b/data/asusd.service
-index 9f0ee84..66add89 100644
+index 9f0ee84..8b5d466 100644
 --- a/data/asusd.service
 +++ b/data/asusd.service
-@@ -3,10 +3,13 @@ Description=ASUS Notebook Control
- StartLimitInterval=200
+@@ -1,16 +1,18 @@
+ [Unit]
+ Description=ASUS Notebook Control
+-StartLimitInterval=200
++StartLimitInterval=0
  StartLimitBurst=2
  Before=multi-user.target
 +After=supergfxd.service
@@ -11,9 +14,14 @@ index 9f0ee84..66add89 100644

  [Service]
  Environment=IS_SERVICE=1
- ExecStartPre=/bin/sleep 2
-+StateDir=asusd
+-ExecStartPre=/bin/sleep 2
  ExecStart=/usr/bin/asusd
++StateDirectory=asusd
  Restart=on-failure
  Restart=always
-
+-RestartSec=1
++RestartSec=4
+ Type=dbus
+ BusName=org.asuslinux.Daemon
+ SELinuxContext=system_u:system_r:unconfined_t:s0
+
\ No newline at end of file
```
