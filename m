From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: virt-manager: enable aarch64-darwin
Date: Wed, 30 Jun 2021 23:52:10 +0000
Message-ID: <128767.rc661881386@nixpkgs.nixlore.dev>
In-Reply-To: <128767.patch.d2f4b8e72266@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev> <128767.patch.d2f4b8e72266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767#discussion_r661881386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gtk-vnc/default.nix b/pkgs/tools/admin/gtk-vnc/default.nix
> @@ -49,9 +53,11 @@ stdenv.mkDerivation rec {
> [...]
>      cyrus_sasl
> -    libpulseaudio
>      gtk3
> -  ];
> +  ] ++ lib.optional stdenv.isLinux libpulseaudio;
> +
> +  mesonFlags = [
> +  ] ++ lib.optional stdenv.isDarwin "-Dpulseaudio=disabled";

```suggestion
  mesonFlags = lib.optional stdenv.isDarwin "-Dpulseaudio=disabled";
```
