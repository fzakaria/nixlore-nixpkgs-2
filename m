From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: take care not to pull in module sources as runtime deps
Date: Fri, 20 May 2022 23:14:30 +0000
Message-ID: <173721.rc878591357@nixpkgs.nixlore.dev>
In-Reply-To: <173721.rc878307392@nixpkgs.nixlore.dev>
References: <173721@nixpkgs.nixlore.dev> <173721.rc878307392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173721#discussion_r878591357
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -158,9 +158,16 @@ stdenv.mkDerivation {
> [...]
> +
> +  disallowedReferences = map (m: m.src) modules;
> +
> +  postInstall =
> +    let
> +      noSourceRefs = lib.concatMapStrings (m: "remove-references-to -t ${m.src} $out/sbin/nginx\n") modules;
> +    in noSourceRefs + (if postInstall != null then postInstall else ''
> +      mv $out/sbin $out/bin

Ah, don't worry. Didn't read the diff well enough.

> Don't all derivations provide their executables in 'bin' only?

They do, but: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/move-sbin.sh

This whole thing is kind of weird, tbh. If you feel like it's out of scope, we can go ahead as is, but we could also just change the `postInstall ? null` to `postInstall ? ""` and remove this `mv` and replace the whole `if … then … else` thing with a simple `+`. Although… maybe that needs a `\n` before the `+`? Is that why you're using `concatMapStrings` instead of `concatMapStringsSep`?
