From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 03 Jan 2023 18:12:16 +0000
Message-ID: <208780.rc1060836433@nixpkgs.nixlore.dev>
In-Reply-To: <208780.rc1060820887@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev> <208780.rc1060820887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#discussion_r1060836433
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -226,6 +226,38 @@ in
> [...]
> +            ProtectSystem = true;
> +            ProtectHome = true;
> +            PrivateTmp = true;
> +            PrivateDevices = true;
> +            PrivateUsers = false;
> +            ProtectHostname = true;
> +            ProtectClock = true;
> +            ProtectKernelTunables = false;

For example, these changes work on my test virtual machine:
```diff
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 4cf86653205..bcd6361ec1b 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -230,13 +230,14 @@ in
             ProcSubset = "all";
             ProtectProc = "invisible";
             # Access write directories
+            ReadWritePaths = [ "/etc/resolv.conf" "/var/db/dhcpcd" ];
             UMask = "0027";
             # Capabilities
             CapabilityBoundingSet = [ "CAP_NET_ADMIN" "CAP_NET_BIND_SERVICE" "CAP_NET_RAW" "CAP_SETGID" "CAP_SETUID" "CAP_SYS_CHROOT" ];
             # Security
             NoNewPrivileges = true;
             # Sandboxing
-            ProtectSystem = true;
+            ProtectSystem = "strict";
             ProtectHome = true;
             PrivateTmp = true;
             PrivateDevices = true;
```
But these parameters do not work in the `nixosTests.networking.scripted.dhcpDefault` test. I can't figure out why. That's why I deleted these changes.
