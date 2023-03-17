From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: init at 6.5.0
Date: Fri, 17 Mar 2023 16:22:44 +0000
Message-ID: <221183.rc1140445197@nixpkgs.nixlore.dev>
In-Reply-To: <221183.rc1136766366@nixpkgs.nixlore.dev>
References: <221183@nixpkgs.nixlore.dev> <221183.rc1136766366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221183#discussion_r1140445197
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, dbus
> +, openssl }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "git-ps-rs";
> +  version = "6.5.0";
> +
> +  nativeBuildInputs = [ pkg-config libgpg-error gpgme dbus ];

I'm not certain that it is being linked against. It seems just a gpg command is being run during configuration of one of the cargo dependencies.
