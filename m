From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: preserve vapi files
Date: Sun, 30 May 2021 02:08:44 +0000
Message-ID: <124913.rc642006481@nixpkgs.nixlore.dev>
In-Reply-To: <124913.patch.629a74477f70@nixpkgs.nixlore.dev>
References: <124913@nixpkgs.nixlore.dev> <124913.patch.629a74477f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124913#discussion_r642006481
X-GitHub-Login: SuperSandro2000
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

```suggestion
    rm -r $out/{bin,etc,lib/{pulse-*,systemd}}
```
