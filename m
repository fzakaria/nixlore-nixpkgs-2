From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-unit-options: document correct wantedBy default for user units
Date: Tue, 01 Nov 2022 15:39:07 +0000
Message-ID: <198839.rc1010579345@nixpkgs.nixlore.dev>
In-Reply-To: <198839.patch.baa17fdea78d@nixpkgs.nixlore.dev>
References: <198839@nixpkgs.nixlore.dev> <198839.patch.baa17fdea78d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198839#discussion_r1010579345
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -89,6 +89,11 @@ in rec {
>          NixOS, setting this option instead causes the equivalent
>          inverse `.wants` symlink to be present,
>          establishing the same desired relationship in a stateless way.
> +
> +        Note that for user units (`systemd.user.<name>.*`)
> +        the standard way to make a unit start by default
> +        at login of the user `<name>`
> +        is to set this option to `[ "default.target" ]`.

I tried to rewrite this section a bit to move the more important bits a bit up: https://github.com/NixOS/nixpkgs/compare/master...Mic92:nixpkgs:doc/systemd-wantedBy?expand=1
Let me what you think.
