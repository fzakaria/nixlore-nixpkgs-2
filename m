From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: add darwin support
Date: Tue, 02 Aug 2022 13:41:25 +0000
Message-ID: <184329.rc935611520@nixpkgs.nixlore.dev>
In-Reply-To: <184329.patch.fd031c029969@nixpkgs.nixlore.dev>
References: <184329@nixpkgs.nixlore.dev> <184329.patch.fd031c029969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184329#discussion_r935611520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -88,7 +95,7 @@ stdenv.mkDerivation rec {
>    );
>  
>    mesonFlags = [
> -    "-Dalsa=${if !libOnly then "enabled" else "disabled"}"
> +    "-Dalsa=${if !libOnly && stdenv.isLinux then "enabled" else "disabled"}"

I think we should move that into an assert that libOnly does not work on darwin
