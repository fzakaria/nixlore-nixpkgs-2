From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 16:08:45 +0000
Message-ID: <222536.rc1145073831@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1144916789@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1144916789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1145073831
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1007 @@
> [...]
> +        hostapd_config_file=/run/hostapd/${escapeShellArg interface}.hostapd.conf
> +
> +        rm -f "$mac_allow_file"
> +        touch "$mac_allow_file"
> +        rm -f "$mac_deny_file"
> +        touch "$mac_deny_file"
> +        rm -f "$hostapd_config_file"
> +        cp ${configFileForInterface interface ifcfg} "$hostapd_config_file"

They can contain secrets, so they need to be ephemeral. I don't want my client's MAC addresses to be in my nix-store.
