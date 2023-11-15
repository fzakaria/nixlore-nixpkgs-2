From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Wed, 15 Nov 2023 11:25:17 +0000
Message-ID: <260580.rc1394070361@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1391411087@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1391411087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1394070361
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix b/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +  src = fetchurl {
> +    # Official link: https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
> +    url = "https://web.archive.org/web/20231030150355/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
> +    sha256 = "sha256-47E6emeIYyG0jid7Oqrn2CEKtb9nQhOckFtEMBevZGA=";
> +  };
> +
> +  # Needed due to failing dlopen calls.

Yes, it was `libudev` as well as `libpci` for the previous version. In the latest only `libudev` is still an issue.
