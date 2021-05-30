From: "alex5nader" <alex5nader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: preserve vapi files
Date: Sun, 30 May 2021 20:44:37 +0000
Message-ID: <124913.rc642126221@nixpkgs.nixlore.dev>
In-Reply-To: <124913.rc642006481@nixpkgs.nixlore.dev>
References: <124913@nixpkgs.nixlore.dev> <124913.rc642006481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124913#discussion_r642126221
X-GitHub-Login: alex5nader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -111,7 +111,9 @@ stdenv.mkDerivation rec {
>      ];
>  
>    postInstall = lib.optionalString libOnly ''
> -    rm -rf $out/{bin,share,etc,lib/{pulse-*,systemd}}
> +    find $out/share -maxdepth 1 -mindepth 1 ! -name "vala" -prune -exec rm -r {} \;
> +    find $out/share/vala -maxdepth 1 -mindepth 1 ! -name "vapi" -prune -exec rm -r {} \;
> +    rm -rf $out/{bin,etc,lib/{pulse-*,systemd}}

I've realized that this -f flag is because `$out/lib/systemd` is only present when systemd support is enabled. -f prevents the build from failing if it isn't. We can either keep the -f flag or remove it and add something like `[ -d $out/lib/systemd ] && rm -r $out/lib/systemd`.
