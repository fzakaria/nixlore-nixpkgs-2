From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Thu, 22 Jun 2023 09:33:16 +0000
Message-ID: <222536.rc1238266036@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1238071576@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1238071576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1238266036
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1283 @@
> [...]
> +
> +            channel = mkOption {
> +              default = 7;
> +              example = 11;
> +              type = types.int;
> +              description = mdDoc ''
> +                The channel to operate on. Use 0 to enable ACS (Automatic Channel Selection).
> +                Beware that not every device supports ACS in which case {command}`hostapd`

Some devices support it, but the vast majority of kernel drivers does *not* implement it. You want to use it when you can, but you'll likely only be able to use it on very well supported chipsets. `mt7921` based cards works for example.
