From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Tue, 14 Nov 2023 14:00:51 +0000
Message-ID: <260241.rc1392625377@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1391825774@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1391825774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1392625377
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -94,6 +98,17 @@ in {
> [...]
> +      description = lib.mdDoc ''
> +        Where the XBOOTLOADER partition is mounted.
> +
> +        If set, this partition will be used as $BOOT to store boot loader entries and extra files
> +        instead of the ESP.
> +      '';
> +    };
> +

I think it should be a blocker yes. As it is, an uncaring user might end up making their machine unbootable, we should have guards against that. Using an assertion doesn't seem to be the good implementation if there is a `systemd-gpt-auto-generator` usecase but something in the backend should be possible.
