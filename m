From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Sat, 01 Jan 2022 17:47:32 +0000
Message-ID: <153087.rc777125882@nixpkgs.nixlore.dev>
In-Reply-To: <153087.patch.702c31a6ace6@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev> <153087.patch.702c31a6ace6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#discussion_r777125882
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, lib, fetchFromGitHub, sconsPackages, ragel, gengetopt, pkg-config,
> +  libuv,
> +  openfec ? null,
> +  libunwind ? null,
> +  libpulseaudio ? null

Don't add null fallbacks for dependencies. That way we can detect at eval time if some dependency is missing from nixpkgs entirely. Dependencies are evaluated lazily (beyond checking that they exist) so nothing is done to them until they actually get used.
