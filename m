From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: add darwin support
Date: Tue, 02 Aug 2022 13:49:56 +0000
Message-ID: <184329.rc935621501@nixpkgs.nixlore.dev>
In-Reply-To: <184329.rc935611520@nixpkgs.nixlore.dev>
References: <184329@nixpkgs.nixlore.dev> <184329.rc935611520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184329#discussion_r935621501
X-GitHub-Login: wegank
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

I think it's more appropriate to move the logic to, perhaps, alsaSupport?
