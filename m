From: "alex5nader" <alex5nader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: preserve vapi files
Date: Thu, 12 Aug 2021 19:32:02 +0000
Message-ID: <124913.rc688027822@nixpkgs.nixlore.dev>
In-Reply-To: <124913.rc686495560@nixpkgs.nixlore.dev>
References: <124913@nixpkgs.nixlore.dev> <124913.rc686495560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124913#discussion_r688027822
X-GitHub-Login: alex5nader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -114,7 +114,10 @@ stdenv.mkDerivation rec {
>      ];
>  
>    postInstall = lib.optionalString libOnly ''
> -    rm -rf $out/{bin,share,etc,lib/{pulse-*,systemd}}
> +    find $out/share -maxdepth 1 -mindepth 1 ! -name "vala" -prune -exec rm -r {} \;
> +    find $out/share/vala -maxdepth 1 -mindepth 1 ! -name "vapi" -prune -exec rm -r {} \;
> +    [ -d $out/lib/systemd ] && rm -r $out/lib/systemd

Just tested this, and it seems useSystemd is true for libpulseaudio, but this directory is not created, so the build fails.
