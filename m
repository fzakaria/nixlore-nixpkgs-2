From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: use shared libslirp instead of vendored
Date: Sat, 24 Oct 2020 23:31:55 +0000
Message-ID: <101608.rc511525488@nixpkgs.nixlore.dev>
In-Reply-To: <101608.patch.163184f42993@nixpkgs.nixlore.dev>
References: <101608@nixpkgs.nixlore.dev> <101608.patch.163184f42993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101608#discussion_r511525488
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
>    buildInputs =
>      [ zlib glib perl pixman
>        vde2 texinfo makeWrapper lzo snappy
> -      gnutls nettle curl
> +      gnutls nettle curl libslirp

Is this a strictly required dependency of some sorts? If not please give it a feature flag that defaults to `!nixosTestRunner` like with many of the features above.
