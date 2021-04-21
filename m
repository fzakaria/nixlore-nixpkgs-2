From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Wed, 21 Apr 2021 20:03:42 +0000
Message-ID: <119974.rc617840606@nixpkgs.nixlore.dev>
In-Reply-To: <119974.patch.cb5c4fcd3c5d@nixpkgs.nixlore.dev>
References: <119974@nixpkgs.nixlore.dev> <119974.patch.cb5c4fcd3c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974#discussion_r617840606
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -273,8 +280,24 @@ let
>      export with_serial
>      clear
>      set timeout=10
> +
> +    # This message will only be viewable when "gfxterm" is not used.
> +    echo "Please press 't' to show the boot menu on this console"
> +

With more testing I see that this is shown for just enough time on the device's display (e.g. pinebook pro).

This could cause confusion. I'm thinking about rephrasing it to something like:

```
Loading graphical boot menu...
Press 't' to show use text boot menu on this text console...
```

This should make it more obvious that, even though it's showing for only 1~2 seconds, that something is loading, rather than just a prompt to press 't'.

The comment will need to be amended to say it's also shown for a short while on the display before the graphical boot menu is drawn.
