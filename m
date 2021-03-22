From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Mon, 22 Mar 2021 15:32:23 +0000
Message-ID: <113716.rc598826542@nixpkgs.nixlore.dev>
In-Reply-To: <113716.patch.84670bf68126@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev> <113716.patch.84670bf68126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#discussion_r598826542
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/0001-Implement-read-only-mode-for-ssids.patch b/pkgs/os-specific/linux/wpa_supplicant/0001-Implement-read-only-mode-for-ssids.patch
> @@ -0,0 +1,130 @@
> [...]
> + 				wpa_printf(MSG_ERROR, "Line %d: failed to "
> + 					   "parse network block.", line);
> +@@ -1591,7 +1592,7 @@ int wpa_config_write(const char *name, struct wpa_config *config)
> + 	}
> +
> + 	for (ssid = config->ssid; ssid; ssid = ssid->next) {
> +-		if (ssid->key_mgmt == WPA_KEY_MGMT_WPS || ssid->temporary)
> ++		if (ssid->key_mgmt == WPA_KEY_MGMT_WPS || ssid->temporary || ssid->ro == 1)

`if (ssid->key_mgmt == WPA_KEY_MGMT_WPS || ssid->temporary || ssid->ro)`

See how they used `temporary`.
