From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sun, 16 Aug 2020 10:06:27 +0000
Message-ID: <95569.rc471092809@nixpkgs.nixlore.dev>
In-Reply-To: <95569.rc471090965@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.rc471090965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r471092809
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim b/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim
> @@ -0,0 +1,102 @@
> [...]
> +import strutils
> +
> +# Wrapper type as used by the wrapper-generation code as well in the actual wrapper.
> +
> +type
> +    SetVar* = object
> +        variable*: string
> +        value*: string

`environment.set` is a sequence of `SetVar` objects where `SetVar` has the fields `variable `and `value`.

I see what you're after. What I did here is basically take the `makeWrapper` arguments as is. If you want `export HELLO="foo:bar"` then in case of `makeWrapper` write `--set HELLO "foo:bar"`, and so you have variable `HELLO` and value `foo:bar`. In that case one does not need to know what separator is used.
