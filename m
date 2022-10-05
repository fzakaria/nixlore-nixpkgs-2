From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Wed, 05 Oct 2022 00:42:46 +0000
Message-ID: <194479.rc987437501@nixpkgs.nixlore.dev>
In-Reply-To: <194479.patch.ae83ba7b41af@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.patch.ae83ba7b41af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r987437501
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -7,6 +7,8 @@
>  , backend            ? "webengine"
>  , pipewireSupport    ? stdenv.isLinux
>  , pipewire_0_2
> +, enableWideVine     ? false
> +, widevine-cdm

Here's something to consider.

There are two attributes, `enableWideVine` and `widevine-cdm`, which could be replaced with:

`widevine-cdm ? null`

This makes it explicit that `widevine-cdm` is not used by default. The equivalent of `if enableWideVine then this else that` would be `if widevine-cdm != null then this else that`
