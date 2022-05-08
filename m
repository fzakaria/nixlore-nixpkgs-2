From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/boot: fix intermittent biosUsb failure
Date: Sun, 08 May 2022 13:36:52 +0000
Message-ID: <172059.rc867492905@nixpkgs.nixlore.dev>
In-Reply-To: <172059.patch.9468cef57256@nixpkgs.nixlore.dev>
References: <172059@nixpkgs.nixlore.dev> <172059.patch.9468cef57256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172059#discussion_r867492905
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -114,8 +114,28 @@ in {
>        cdrom = "${iso}/iso/${iso.isoName}";
>      };
> 
> -    biosUsb = makeBootTest "bios-usb" {
> +    biosUsb = let
> +      seabiosNoTSC = pkgs.seabios.overrideAttrs (_: {
> +        configurePhase = ''
> +          cat > .config << EOF

I think it would be neat to add 'tsc' and 'csm' parameters to the `seabios` derivation, but this works as well :)
