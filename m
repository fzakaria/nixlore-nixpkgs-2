From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Mon, 21 Feb 2022 07:24:25 +0000
Message-ID: <159546.rc810837225@nixpkgs.nixlore.dev>
In-Reply-To: <159546.patch.a55e18125780@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev> <159546.patch.a55e18125780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#discussion_r810837225
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
>      "-Delogind=disabled"
>      "-Ddoc=${mesonEnableFeature enableDocs}"
>      "-Dintrospection=${mesonEnableFeature enableGI}"
> +    "-Dsystemd-system-service=true"

```suggestion
    "-Dsystemd-system-service=true"
    "-Dsystemd-system-unit-dir=${placeholder "out"}/lib/systemd/system"
```

Otherwise it fails to build with:

```
PermissionError: [Errno 13] Permission denied: '/nix/store/...-systemd-249.7/lib/systemd/system'
```
