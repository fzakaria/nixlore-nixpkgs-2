From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 16:08:03 +0000
Message-ID: <222536.rc1145072416@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1144901744@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1144901744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1145072416
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1007 @@
> [...]
> +        # Finally append extraConfig if necessary.
> +        ++ optional (ifcfg.extraConfig != "") ''
> +          cat >> "$hostapd_config_file" <<EOF
> +
> +          ##### User-provided extra configuration ##########################################
> +
> +          EOF
> +          cat ${escapeShellArg (pkgs.writeText ifcfg.extraConfig)} >> "$hostapd_config_file"

I'm not sure I fully understand what you mean, what would the benefit be for having the extraConfig in /etc?
