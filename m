From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: add languagePacks config
Date: Sun, 18 Dec 2022 12:51:35 +0000
Message-ID: <206698.rc1051594719@nixpkgs.nixlore.dev>
In-Reply-To: <206698.patch.8153ba84caad@nixpkgs.nixlore.dev>
References: <206698@nixpkgs.nixlore.dev> <206698.patch.8153ba84caad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206698#discussion_r1051594719
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -136,10 +244,19 @@ in
> [...]
>          (_: value: { Value = value; Status = cfg.preferencesStatus; })
>          cfg.preferences);
> +      ExtensionSettings = listToAttrs (map
> +        (lang: nameValuePair
> +          "langpack-${lang}@firefox.mozilla.org"
> +          {
> +            installation_mode = "normal_installed";
> +            install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";

Is this done during runtime?
