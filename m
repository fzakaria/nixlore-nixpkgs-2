From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Thu, 22 Jun 2023 09:58:34 +0000
Message-ID: <222536.rc1238296832@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1238064058@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1238064058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1238296832
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1283 @@
> [...]
> +# All hope abandon ye who enter here. hostapd's configuration
> +# format is ... special, and you won't be able to infer any
> +# of their assumptions from just reading the "documentation"
> +# (i.e. the example config). Assume footguns at all points -
> +# to make informed decisions you will probably need to look
> +# at hostapd's code. You have been warned, proceed with care.
> +let
> +  inherit

Is this a relevant change though?

Since some consider [`with lib` to be an antipattern](https://nix.dev/recipes/best-practices#with-scopes) I chose this to make the code more readable without having `lib.` bloating the line everywhere. Since serveral files in nixpkgs do the same thing I didn't expect this to be controversial.
