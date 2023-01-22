From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kime: 2.5.6 -> 3.0.2
Date: Sun, 22 Jan 2023 15:41:31 +0000
Message-ID: <211937.rc1083478623@nixpkgs.nixlore.dev>
In-Reply-To: <211937.patch.7d48afab8491@nixpkgs.nixlore.dev>
References: <211937@nixpkgs.nixlore.dev> <211937.patch.7d48afab8491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211937#discussion_r1083478623
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/kime.nix b/nixos/modules/i18n/input-method/kime.nix
> @@ -43,7 +42,12 @@ in
>        XMODIFIERS    = "@im=kime";
>      };
>  
> -    environment.etc."xdg/kime/config.yaml".text = replaceStrings [ "\\\\" ] [ "\\" ] (builtins.toJSON cfg.config);

this should use `yamlFormat.generate` instead of json or manual assembly of the file.
