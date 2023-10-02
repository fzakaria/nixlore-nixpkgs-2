From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Mon, 02 Oct 2023 22:12:48 +0000
Message-ID: <243242.rc1343214266@nixpkgs.nixlore.dev>
In-Reply-To: <243242.rc1342637895@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.rc1342637895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1343214266
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -146,17 +149,21 @@ assert withCoredump -> withCompression;
>  assert withHomed -> withCryptsetup;
>  assert withHomed -> withPam;
>  assert withUkify -> withEfi;
> +assert withRepart -> withCryptsetup;
> +assert withBootloader -> withEfi;

These are all the platforms where `isEfi` is true:

https://github.com/NixOS/nixpkgs/blob/0c19eb6916ade1024700a42ef72ba69656053f3c/lib/systems/inspect.nix#L94-L100

It seems like `withBootloader` should default to the value of `withEfi`.
