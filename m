From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Thu, 02 Dec 2021 23:04:32 +0000
Message-ID: <148257.rc761531308@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc761123339@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc761123339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761531308
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -113,6 +111,7 @@ stdenv.mkDerivation rec {
>      at-spi2-core
>      enchant2
>      libepoxy
> +    geoclue2

> ehm, you missed that libsecret and geoclue2 are actually completely independent, the real conflict is between `assert` and `override`/`overrideAttrs` which don't work as expected (e.g. you can pass an updated parameter, but the original parameter at `callPackage` "calltime" after recusion through overlays gets used, so when globally setting `geoclue2=null;` in an overlay, the assert is always hit without any way to work around that)

Oh, the `assert` vs. `override` is a well-known issue, it just did not occur to me that this is the motivation. It would be useful to mention it in the commit messages. I was also confused about the `libsecret` connection by the webkitgtk commit message since it only mentioned geolocation.

> also, I think the option is pretty redundant, especially with the assert in place.

I can see it being redundant when the `geoclue2` is the sole dependency of the feature. I would still prefer not passing it to inputs when it is `null`. **Edit:** looks good now, modulo the style issues.

>how does it currently react when passing `null` into `buildInputs`? I was able to "nullify" some attributes of `nixpkgs` in an overlay, and haven't yet hit any assert (besides the one in `webkitgtk`), trace, warning, or such.

It might not be visible when building the package. The issue is that this breaks the expectation that `buildInputs` only contain derivations. Personally, I have seen few breakages in various maintenance and linting tools manipulating packages. And there were also some issues with structured-attrs (though that was with lists within `buildInputs`).

And while filtering would fix the issue for majority of tools (the only exception would be linters that inspect `mkDerivation` arguments like nixpkgs-hammering), allowing `null` would blur the boundary between intentional and accidental. As I understand it, at the moment, even though it is not checked, `null` is not a valid input. If we suddenly allowed that value, we would no longer be able to distinguish between the case when a dependency is removed intentionally and when `null` is passed accidentally.

Allowing to pass `null` to inputs might even be a reasonable thing to do but I would avoid it until there is a consensus that it is a good idea.
