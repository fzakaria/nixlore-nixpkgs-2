From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Wed, 21 Jun 2023 04:48:58 +0000
Message-ID: <238117.rc1236276006@nixpkgs.nixlore.dev>
In-Reply-To: <238117.rc1232873272@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev> <238117.rc1232873272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117#discussion_r1236276006
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -103,84 +92,102 @@ let
> [...]
> -      "newspeak-cog-spur" = buildVM {
> -        platformDir = "linux64x64";
> -        vmName = "newspeak.cog.spur";
> +  newspeak-cog-spur = buildVM {
> +    vmName = "newspeak.cog.spur";
> +    platforms = {
> +      x86_64-linux = (final: prev: {
>          scriptName = "newspeak";

I apologize for stepping away from this for a few days. Coming back to it, I think I understand the logic now like this:

![opensmalltalk-vm-1](https://github.com/NixOS/nixpkgs/assets/3806110/0e1586e8-30c1-4fa9-a939-028b417eede1)

I lean more toward something like this:

![opensmalltalkvm-2](https://github.com/NixOS/nixpkgs/assets/3806110/1efc2e04-f72f-483a-befe-2df9a8991237)

which is less flexible because it does not have the backward arrows but I feel easier to understand because of it.

But this in the end is a matter of personal taste, so if you like the current approach I don't mind.
