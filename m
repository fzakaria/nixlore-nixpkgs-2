From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: preserve vapi files
Date: Wed, 11 Aug 2021 05:10:21 +0000
Message-ID: <124913.rc686495560@nixpkgs.nixlore.dev>
In-Reply-To: <124913.patch.629a74477f70@nixpkgs.nixlore.dev>
References: <124913@nixpkgs.nixlore.dev> <124913.patch.629a74477f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124913#discussion_r686495560
X-GitHub-Login: doronbehar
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

```suggestion
    ${lib.optionalString useSystemd "rm -r $out/lib/systemd"}
```
