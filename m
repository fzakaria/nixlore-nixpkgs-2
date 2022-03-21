From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Mon, 21 Mar 2022 01:19:49 +0000
Message-ID: <160097.rc830706229@nixpkgs.nixlore.dev>
In-Reply-To: <160097.rc830705951@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev> <160097.rc830705951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#discussion_r830706229
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -62,53 +70,46 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Dasyncns=${if !libOnly then "enabled" else "disabled"}"
> +    "-Davahi=${if zeroconfSupport then "enabled" else "disabled"}"
> +    "-Dbluez5=${if !libOnly then "enabled" else "disabled"}"
> +    "-Dbluez5-gstreamer=disabled"
> +    "-Ddatabase=simple"
> +    "-Ddoxygen=false"
> +    "-Delogind=disabled"
> +    "-Dgsettings=${if stdenv.buildPlatform == stdenv.hostPlatform then "enabled" else "disabled"}"

I see this carries over from the previous autotools configureFlags, this is fine then. But still this deserves a comment in case anyone remembers why this is necessary.
