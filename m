From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: remove compat for 15.0
Date: Thu, 25 Aug 2022 19:17:47 +0000
Message-ID: <188275.rc955334583@nixpkgs.nixlore.dev>
In-Reply-To: <188275.patch.238003a0094e@nixpkgs.nixlore.dev>
References: <188275@nixpkgs.nixlore.dev> <188275.patch.238003a0094e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188275#discussion_r955334583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -154,11 +154,7 @@ stdenv.mkDerivation rec {
> [...]
>  
>    passthru = {
> -    pulseDir =
> -      if (lib.versionAtLeast version "16.0") then
> -        "lib/pulseaudio"
> -      else
> -        "lib/pulse-" + lib.versions.majorMinor version;
> +    pulseDir = "lib/pulseaudio";

Thats only used in two places where we can now hardcode the path and remove this.
