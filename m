From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: give wheel dbus access
Date: Fri, 29 Jul 2022 15:09:28 +0000
Message-ID: <173318.rc933369535@nixpkgs.nixlore.dev>
In-Reply-To: <173318.patch.081c0a87b55c@nixpkgs.nixlore.dev>
References: <173318@nixpkgs.nixlore.dev> <173318.patch.081c0a87b55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173318#discussion_r933369535
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/wheel_dbus_access.patch b/pkgs/os-specific/linux/wpa_supplicant/wheel_dbus_access.patch
> @@ -0,0 +1,22 @@
> [...]
> +
> +                 <allow send_destination="fi.w1.wpa_supplicant1"/>
> +                 <allow send_interface="fi.w1.wpa_supplicant1"/>
> +                 <allow receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
> +         </policy>
> +-        <policy context="default">
> +-                <deny own="fi.w1.wpa_supplicant1"/>
> +-                <deny send_destination="fi.w1.wpa_supplicant1"/>

If I'm reading https://dbus.freedesktop.org/doc/dbus-daemon.1.html correctly then the default for "sending" and ''owning" is already "deny", so these should be no-ops.

Why would you want to remove them here? And if you want that, shouldn't that be proposed upstream?
