From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Mon, 12 Dec 2022 18:44:25 +0000
Message-ID: <172237.rc1046241279@nixpkgs.nixlore.dev>
In-Reply-To: <172237.rc1043885892@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.rc1043885892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1046241279
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
> @@ -0,0 +1,143 @@
> [...]
> +        grub
> +        uefi
> +      ];
> +    };
> +
> +    testScript = ''
> +      machine.start()
> +      machine.wait_for_unit("multi-user.target")

All that's missing is: `boot.loader.grub.efiSupport = true;` in `grub` and it should work.
