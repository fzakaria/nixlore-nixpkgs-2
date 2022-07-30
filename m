From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: workaround a cross-compilation issue
Date: Sat, 30 Jul 2022 08:00:59 +0000
Message-ID: <183866.rc933769856@nixpkgs.nixlore.dev>
In-Reply-To: <183866.patch.be77d9d444a8@nixpkgs.nixlore.dev>
References: <183866@nixpkgs.nixlore.dev> <183866.patch.be77d9d444a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183866#discussion_r933769856
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -1,7 +1,9 @@
>  { lib, stdenv, fetchFromGitHub, cmake, pkg-config
>  , alsaSupport ? !stdenv.isDarwin, alsa-lib
>  , dbusSupport ? !stdenv.isDarwin, dbus
> -, pipewireSupport ? !stdenv.isDarwin, pipewire
> +# error: 'isnormal' was not declared in this scope; did you mean 'std::isnormal'?
> +# https://github.com/NixOS/nixpkgs/issues/183774
> +, pipewireSupport ? !stdenv.isDarwin && stdenv.hostPlatform == stdenv.buildPlatform, pipewire

Meh, it's not great to disable it altogether, but I did the same in my own tree. I can live with it for now
