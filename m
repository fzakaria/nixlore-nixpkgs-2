From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 11:10:04 +0000
Message-ID: <137133.rc705226760@nixpkgs.nixlore.dev>
In-Reply-To: <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705226760
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +# You only need this if 'iw' can not recognize your adapter.
> +, useWirelessTools ? true
> +
> +# You only need this if you wish to show WiFi QR codes in terminal
> +, useQrencode ? true
> +}:
> +
> +assert useHaveged        -> !isNull haveged;

These asserts can be removed (see `null` comment above).
