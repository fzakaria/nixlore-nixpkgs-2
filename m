From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-unwrapped: do not require addons to be signed
Date: Wed, 12 Jul 2023 00:49:57 +0000
Message-ID: <242781.rc1260432405@nixpkgs.nixlore.dev>
In-Reply-To: <242781.rc1259995353@nixpkgs.nixlore.dev>
References: <242781@nixpkgs.nixlore.dev> <242781.rc1259995353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242781#discussion_r1260432405
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -81,7 +81,9 @@
>        versionSuffix = "b[0-9]*";
>        baseUrl = "https://archive.mozilla.org/pub/devedition/releases/";
>      };
> -  };
> +  }).overrideAttrs (prev: {
> +    MOZ_REQUIRE_SIGNING = "";

Fixed
