From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add dunst service
Date: Sat, 06 Feb 2021 18:23:35 +0000
Message-ID: <112100.rc571468145@nixpkgs.nixlore.dev>
In-Reply-To: <112100.rc571403218@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev> <112100.rc571403218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100#discussion_r571468145
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,289 @@
> [...]
> +
> +config =
> +  let
> +    dunstValueString = v: with builtins;
> +      let err = t: v: abort
> +        ("generators.mkValueStringDefault: " +
> +         "${t} not supported: ${toPretty {} v}");
> +      in   if isInt      v then toString v

I see now. Thanks for the example I'll incorporate this.
