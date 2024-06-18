From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Tue, 18 Jun 2024 11:34:15 +0000
Message-ID: <214195.rc1644304710@nixpkgs.nixlore.dev>
In-Reply-To: <214195.rc1644268091@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.rc1644268091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1644304710
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-systemview/package.nix b/pkgs/by-name/se/segger-systemview/package.nix
> @@ -0,0 +1,188 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, autoPatchelfHook
> +, segger-jlink
> +, config
> +, acceptLicense ? config.segger-systemview.acceptLicense or false

This type of interaction is not ideal. Relying on configuration in `config` is even less ideal. This is not how a normal package manager should work. If emphasis on license is very important, just use a custom unfree license with link in `meta.license`.
