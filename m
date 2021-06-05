From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sat, 05 Jun 2021 05:00:11 +0000
Message-ID: <102341.rc645942311@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc547819586@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc547819586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r645942311
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/anbox.nix b/nixos/tests/anbox.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ];
> +
> +    test-support.displayManager.auto.user = "alice";
> +
> +    virtualisation.anbox.enable = true;
> +    virtualisation.memorySize = 1500;
> +
> +    programs.adb.enable = true;

(Will probably adapt to the new PR)

I think it's time we have a non-SDK package for adb, fastboot and friends.

And there is one!

 - https://github.com/nmeum/android-tools

This is currently in use by Alpine Linux

 - https://git.alpinelinux.org/aports/tree/community/android-tools/APKBUILD
