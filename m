From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libadwaita: 1.0.0-alpha.2 -> 1.0.0.alpha.3
Date: Thu, 14 Oct 2021 15:14:27 +0000
Message-ID: <141299.rc729086940@nixpkgs.nixlore.dev>
In-Reply-To: <141299.patch.28331311a337@nixpkgs.nixlore.dev>
References: <141299@nixpkgs.nixlore.dev> <141299.patch.28331311a337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141299#discussion_r729086940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
> @@ -54,13 +57,22 @@ stdenv.mkDerivation rec {
> [...]
>  
>    checkPhase = ''
> -    xvfb-run meson test
> +    runHook preCheck
> +
> +    HOME=$TEMPDIR xvfb-run \
> +      dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf \
> +      meson test

While at it, we should also switch to `meson test --print-errorlogs` like the setup hook does.
