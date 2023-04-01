From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sat, 01 Apr 2023 14:18:29 +0000
Message-ID: <222536.rc1155116870@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1155116870
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1011 @@
> [...]
> +
> +      ${optionalString (ifcfg.authentication.wpaPassword != null) ''
> +        wpa_passphrase=${ifcfg.authentication.wpaPassword}
> +      ''}
> +      ${optionalString (ifcfg.authentication.wpaPskFile != null) ''
> +        wpa_passphrase=${ifcfg.authentication.wpaPskFile}
> +      ''}
> +      ${optionalString (ifcfg.authentication.saePasswords != []) (concatMapStrings (pw: "sae_password=${pw}\n") ifcfg.authentication.saePasswords)}

this cannot work as `pw` is not necessarily a string :P
