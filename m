From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_harfbuzz:_2.6.7_=E2=86=92_2.7.1?=
Date: Sun, 23 Aug 2020 19:13:19 +0000
Message-ID: <96105.rc475254402@nixpkgs.nixlore.dev>
In-Reply-To: <96105.patch.820b5f1c2abe@nixpkgs.nixlore.dev>
References: <96105@nixpkgs.nixlore.dev> <96105.patch.820b5f1c2abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96105#discussion_r475254402
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -33,19 +38,23 @@ stdenv.mkDerivation {
> [...]
> -    ++ stdenv.lib.optional withCoreText "--with-coretext=yes";
> +  mesonFlags = [
> +    (boolMesonFlag "graphite" withGraphite2)
> +    (boolMesonFlag "icu" withIcu)
> +    (boolMesonFlag "coretext" withCoreText)
> +    (boolMesonFlag "gobject" true)
> +    (boolMesonFlag "introspection" true)
> +    (boolMesonFlag "tests" true)

We default auto-features to enabled:

https://github.com/NixOS/nixpkgs/blob/7e545bd7f353692cb803d799a3a5aab98b021b4d/pkgs/development/tools/build-managers/meson/setup-hook.sh#L15

So none of these are not necessary.

Tests are even enabled by default:

https://github.com/harfbuzz/harfbuzz/blob/fcddf3b9b43e391a9ec33c823ef22827d18a1fb9/meson_options.txt#L24
