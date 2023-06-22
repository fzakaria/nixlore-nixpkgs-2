From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Thu, 22 Jun 2023 10:04:33 +0000
Message-ID: <222536.rc1238304817@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1238064916@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1238064916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1238304817
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1283 @@
> [...]
>  
> -    # logging (debug level)
> -    logger_syslog=-1
> -    logger_syslog_level=${toString cfg.logLevel}
> -    logger_stdout=-1
> -    logger_stdout_level=${toString cfg.logLevel}
> +      hostapd_config_file=/run/hostapd/${escapeShellArg radio}.hostapd.conf
> +      rm -f "$hostapd_config_file"

Shouldn't make a difference, this is an ephemeral file managed by the module either way. Or do you have something specific in mind?
