From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Tue, 10 Jan 2023 23:17:05 +0000
Message-ID: <208747.rc1066435964@nixpkgs.nixlore.dev>
In-Reply-To: <208747.rc1064207990@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev> <208747.rc1064207990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#discussion_r1066435964
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -402,6 +402,139 @@ rec {
> [...]
> +        else if isBool x then
> +          bool ind x
> +        else if isInt x then
> +          num ind x
> +        else if isFloat x then
> +          num ind x
> +        else if isString x then
> +          if isNumber x then

If https://github.com/NixOS/nix/issues/7578 is implemented, the hex and octal numbers won't need any sort of escaping or wrapping. That is, unless the program parsing the config makes decisions based on the syntax used, which would be decimal regardless of what base the module user used to configured the number.

I don't think we have many examples of wrappers yet, but in the module system we generally use a representation that's an attrset with a `_type` attribute. For example:

```nix
  mkOverride = priority: content:
    { _type = "override";
      inherit priority content;
    };
```

I don't think we have any examples of formats using this approach. (I kind of expected at least something RFC42-like to use this, so sorry for my brevity earlier)
We could add a general `mkUnescape` to `lib`, but otherwise I don't know exactly where to put it. Perhaps we could have `(formats.foo {}).type` and also `(formats.foo {}).lib`?
The meaning of this `mkUnescape` is that it would take a string and concatenate it directly into the config file without any processing (except perhaps re-indenting, for some formats). This is in contrast to regular strings, which should be escaped to become strings in the target config language. This means that the string is reinterpreted according to the target configuration language syntax, and this would allow a user to specify any syntax, assuming it's going to be valid in the end. This includes such things as hex: `lib.mkUnescape "0xc3"` would do the job.

cc @infinisil
