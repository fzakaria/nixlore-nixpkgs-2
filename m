From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 07 Jun 2023 14:08:09 +0000
Message-ID: <222536.rc1221665481@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1221534253@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1221534253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1221665481
X-GitHub-Login: oddlama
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

Could this be an more general issue because the file doesn't end with a newline (because of `concatStringsSep "\n"`)? If so, this should fail in every case and I should probably use `concatStringsMap (x: "${x}\n")`.
