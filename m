From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 07 Jun 2023 12:48:50 +0000
Message-ID: <222536.rc1221534253@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.1fa9f03eecdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1221534253
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1228 @@
> [...]
> +      ++ optional (bssCfg.authentication.mode != "none") ''
> +        wpa_pairwise=${pairwiseCiphers}
> +        rsn_pairwise=${pairwiseCiphers}''
> +      ++ optional (bssCfg.authentication.wpaPassword != null)
> +        "wpa_passphrase=${bssCfg.authentication.wpaPassword}"
> +      ++ optional (bssCfg.authentication.wpaPskFile != null)
> +        "wpa_passphrase=${bssCfg.authentication.wpaPskFile}"
> +      ++ (map genSaePasswordEntry bssCfg.authentication.saePasswords)

I think you're missing a newline here, in case both wpaPasswords and `wpaPskFile` are null:
```suggestion
      ++ (map genSaePasswordEntry bssCfg.authentication.saePasswords)
      ++ optional (bssCfg.authentication.wpaPasswordFile != null ||
                   bssCfg.authentication.saePasswordsFile != null) ""
```
