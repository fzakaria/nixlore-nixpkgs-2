From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Tue, 04 Apr 2023 05:20:18 +0000
Message-ID: <222536.rc1156737842@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1156737842
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1160 @@
> [...]
> +        cp ${writeRadioBaseConfig radio radioCfg} "$hostapd_config_file"
> +
> +        ${optionalString (radioCfg.extraConfig != "") ''
> +          cat >> "$hostapd_config_file" <<EOF
> +
> +          ##### User-provided extra radio configuration ##########################################
> +          EOF
> +          cat ${escapeShellArg (pkgs.writeText radioCfg.extraConfig)} >> "$hostapd_config_file"

I think `writeText` needs a filename from my testing.  So something like

```
cat ${escapeShellArg (pkgs.writeText "filename" radioCfg.extraConfig)} >> "$hostapd_config_file"
```
