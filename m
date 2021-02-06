From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add dunst service
Date: Sat, 06 Feb 2021 16:53:30 +0000
Message-ID: <112100.rc571457582@nixpkgs.nixlore.dev>
In-Reply-To: <112100.rc571403218@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev> <112100.rc571403218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100#discussion_r571457582
X-GitHub-Login: rnhmjoj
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

I meant something like:
```
dunstValueString = v: with builtins;
  let
    err = t: v: abort
      ("generators.mkValueStringDefault: " +
       "${t} not supported: ${toPretty {} v}");

    isValid v = any id [(isInt v) (isString v) v];

  in if isValid v
       then builtins.toJSON v
       else err "this value is" (toString v);
```
You're still doing the same type-checking but reusing the serialisation, which seems to be identical to JSON, in these cases.
