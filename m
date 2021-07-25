From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimon-ng: fix for darwin
Date: Sun, 25 Jul 2021 23:15:02 +0000
Message-ID: <131522.rc676215933@nixpkgs.nixlore.dev>
In-Reply-To: <131522.patch.ad72f8245d1a@nixpkgs.nixlore.dev>
References: <131522@nixpkgs.nixlore.dev> <131522.patch.ad72f8245d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131522#discussion_r676215933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/multimon-ng/default.nix b/pkgs/applications/radio/multimon-ng/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>      sha256 = "01716cfhxfzsab9zjply9giaa4nn4b7rm3p3vizrwi7n253yiwm2";
>    };
>  
> -  buildInputs = [ libpulseaudio libX11 ];
> +  buildInputs = lib.optionals (stdenv.isLinux) [ libpulseaudio libX11 ];

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [ libpulseaudio libX11 ];
```
