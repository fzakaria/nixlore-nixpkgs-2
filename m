From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: add nginx option
Date: Wed, 25 Oct 2023 10:22:38 +0000
Message-ID: <255776.rc1371505952@nixpkgs.nixlore.dev>
In-Reply-To: <255776.rc1357809674@nixpkgs.nixlore.dev>
References: <255776@nixpkgs.nixlore.dev> <255776.rc1357809674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255776#discussion_r1371505952
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -503,6 +533,62 @@ in
> [...]
> +          # Deny access to deleted images folder
> +          "/w/images/deleted".extraConfig = ''
> +            deny all;
> +          '';
> +          # MediaWiki assets (usually images)
> +          "~ ^/w/resources/(assets|lib|src)" = {
> +            tryFiles = "$uri =404";
> +            extraConfig = ''

[These](https://trong.loang.net/nixos-conf/commit/?id=5f1653842dd91fbeff94472f6e3848f12492fd9f) are deployed on our wiki instance, e.g. [/w/skins/Vector/resources/common/images/link-external-small-ltr-progressive.svg](https://nhanh.loang.net/w/skins/Vector/resources/common/images/link-external-small-ltr-progressive.svg) now loads.  The same fix doesn't work for `/w/rest.php` though so I'm hesitant to submit the incomplete patch.
