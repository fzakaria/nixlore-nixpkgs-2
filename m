From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Thu, 22 Jun 2023 06:38:13 +0000
Message-ID: <222536.rc1238063654@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1238063654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -18,6 +18,15 @@
> [...]
> +- Support for WiFi6 (IEEE 802.11ax) and WPA3-SAE-PK was enabled in the `hostapd` package.
> +
> +- The `services.hostapd` module was rewritten to support `passwordFile` style options, configuration of WPA3-SAE, and management of multiple interfaces.
> +
> +  - `hostapd` is now started with additional systemd sandbox/hardening options for better security.
> +  - `services.hostapd.interface` was replaced with a per-radio and per-bss configuration scheme using [services.hostapd.radios](#opt-services.hostapd.radios).
> +  - `services.hostapd.wpa` has been replaced by [services.hostapd.radios.&lt;name&gt;.networks.&lt;name&gt;.authentication.wpaPassword](#opt-services.hostapd.radios._name_.networks._name_.authentication.wpaPassword) and [services.hostapd.radios.&lt;name&gt;.networks.&lt;name&gt;.authentication.saePasswords](#opt-services.hostapd.radios._name_.networks._name_.authentication.saePasswords) which configure passwords WPA2-PSK and WP3-SAE respectively.
> +  - The default authentication has been changed to WPA3-SAE. Options for other (legacy) schemes are stil availabe.

We can't just tell it to use the best supported scheme?
