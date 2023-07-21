From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: build with meson
Date: Fri, 21 Jul 2023 19:58:21 +0000
Message-ID: <244633.rc1271040896@nixpkgs.nixlore.dev>
In-Reply-To: <244633.patch.3ca33e5ef4f8@nixpkgs.nixlore.dev>
References: <244633@nixpkgs.nixlore.dev> <244633.patch.3ca33e5ef4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244633#discussion_r1271040896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -25,66 +24,47 @@ stdenv.mkDerivation rec {
> [...]
> -    "--with-trust-paths=${lib.concatStringsSep ":" [
> -      "/etc/ssl/trust-source"                  # p11-kit trust source
> -      "/etc/ssl/certs/ca-certificates.crt"     # NixOS + Debian/Ubuntu/Arch/Gentoo...
> -      "/etc/pki/tls/certs/ca-bundle.crt"       # Fedora/CentOS
> +  mesonFlags = [
> +    (lib.mesonBool "man" true)
> +    (lib.mesonEnable "systemd" false)
> +    (lib.mesonOption "sysconfdir" "/etc")

Currently using the form without `-D` is more common:

```suggestion
    "--sysconfdir=/etc"
```
