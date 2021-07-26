From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tt-rss: 2021-01-29 -> 2021-06-23 and modules/tt-rss: updated config.php creation
Date: Mon, 26 Jul 2021 18:28:42 +0000
Message-ID: <128141.rc676845012@nixpkgs.nixlore.dev>
In-Reply-To: <128141.rc676215507@nixpkgs.nixlore.dev>
References: <128141@nixpkgs.nixlore.dev> <128141.rc676215507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128141#discussion_r676845012
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -604,6 +611,9 @@ let
>            ''}
>            ln -sf "${tt-rss-config}" "${cfg.root}/config.php"
>            chmod -R 755 "${cfg.root}"
> +          chmod -R 777 "${cfg.root}/${lockDir}"
> +          chmod -R 777 "${cfg.root}/${cacheDir}"
> +          chmod -R 777 "${cfg.root}/${feedIconsDir}"

you can use `ug+rwX` to only set the executable bit on directories I think.
