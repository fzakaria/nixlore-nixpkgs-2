From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 08:18:10 +0000
Message-ID: <93725.rc465555108@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.4bca42a6ec4e@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.4bca42a6ec4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r465555108
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -42,9 +42,11 @@ stdenv.mkDerivation rec {
>      owner = "pipewire";
>      repo = "pipewire";
>      rev = version;
> -    sha256 = "04l66p0wj553gp2zf3vwwh6jbr1vkf6wrq4za9zlm9dn144am4j2";
> +    sha256 = "0q781r32mnm3qy6xcdd2rnb8g50gdi7mi50zmdiq24s24sr8f8r9";
>    };
>  
> +  patches = [ ./alsa-profiles-use-libdir.patch ];

```suggestion
  patches = [
    # Break up a dependency cycle between outputs.
    ./alsa-profiles-use-libdir.patch
  ];
```
