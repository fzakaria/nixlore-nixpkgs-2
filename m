From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulseaudio: fix build on x86_64-darwin
Date: Tue, 10 May 2022 13:20:06 +0000
Message-ID: <172307.rc869227107@nixpkgs.nixlore.dev>
In-Reply-To: <172307.patch.ee67a98c5850@nixpkgs.nixlore.dev>
References: <172307@nixpkgs.nixlore.dev> <172307.patch.ee67a98c5850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172307#discussion_r869227107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -105,10 +117,15 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Ddbus=disabled"
> +    "-Dglib=disabled"
> +    "-Doss-output=disabled"
> +  ];
>  
> -  doCheck = true;
> +  # tests fail on Darwin because of timeouts
> +  doCheck = if stdenv.isLinux then true else false;

```suggestion
  doCheck = stdenv.isLinux;
```
