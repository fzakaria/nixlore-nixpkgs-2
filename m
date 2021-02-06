From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add dunst service
Date: Sat, 06 Feb 2021 16:30:42 +0000
Message-ID: <112100.rc571455157@nixpkgs.nixlore.dev>
In-Reply-To: <112100.rc571403218@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev> <112100.rc571403218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100#discussion_r571455157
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

Are you asking if 
1. I can replace `dunstValueString` with `builtins.toJSON`, or
2. just `toString v`? 

For 1, I think `builtins.toJSON` is accepting of more values than `dunstValueString`. For example, I could set a config value to a list `[1 2 3]` and it would build to `[1, 2, 3]` which isn't a sensible dunst config value. Being more accepting I think would cause user confusion.

For 2. I could do that and I wouldn't have the accepting issues of 1 because of the `if isInt v`, but what does `builtins.toJSON` add over `builtins.toString`.

If you're asking something different and I've misunderstood, I apologize for the confusion. Though I do thank you for pointing out this section of code because line 243 should read `dunstValueString` not `generators.mkValueStringDefault`. I'll fix that.
