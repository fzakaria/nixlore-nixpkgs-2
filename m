From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ninja: reformat expression
Date: Mon, 12 Sep 2022 22:19:55 +0000
Message-ID: <189773.rc968982166@nixpkgs.nixlore.dev>
In-Reply-To: <189773.rc967684314@nixpkgs.nixlore.dev>
References: <189773@nixpkgs.nixlore.dev> <189773.rc967684314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189773#discussion_r968982166
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
> @@ -1,39 +1,67 @@
> [...]
>    version = "1.11.1";
>  
>    src = fetchFromGitHub {
>      owner = "ninja-build";
>      repo = "ninja";
> -    rev = "v${version}";
> -    sha256 = "sha256-LvV/Fi2ARXBkfyA1paCRmLUwCh/rTyz+tGMg2/qEepI=";
> +    rev = "v${finalAttrs.version}";

> not working

You _can_ replace `rec` like this.

I suppose you expect to be able to override both `rev` and `hash` in one go? `finalAttrs` would make this work if `fetchFromGitHub` had a `.override`:

```nix
(ninja.overrideAttrs(_: { version = "9000"; })
).overrideAttrs(old: {
  src = super.src.override (_: { hash = "foo"; });
})
```

It's DRY in terms of the packaging domain, but overriding the "same" derivation twice is a little excessive.

This could be prevented by adding `hash` to the `ninja` derivation directly, but that derivation shouldn't have `hash`, as the `ninja` builder doesn't (and probably shouldn't) use it.
For it to work in one `overrideAttrs`, or perhaps one `overrideAttrs` per derivation (`ninja`, `source`), we'd need further changes, and I don't have a single answer for what those should be.

While we might do slightly better than the status quo, overriding is never going to be really pretty, because it is fundamentally coupled with the implementation of whatever you're overriding.
