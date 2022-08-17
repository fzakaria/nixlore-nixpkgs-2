From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: respect the doCheck parameter
Date: Wed, 17 Aug 2022 17:23:24 +0000
Message-ID: <187061.rc948232148@nixpkgs.nixlore.dev>
In-Reply-To: <187061.rc947769133@nixpkgs.nixlore.dev>
References: <187061@nixpkgs.nixlore.dev> <187061.rc947769133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187061#discussion_r948232148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -110,7 +105,16 @@ stdenv.mkDerivation rec {
> [...]
> +  # prevent tests from being run during the buildPhase
> +  makeFlags = [ "tests=" ];
> +
> +  # Tests will try to communicate with gpg-agent instance via a UNIX socket
> +  # which has a path length limit. Nix on darwin is using a build directory
> +  # that already has quite a long path and the resulting socket path doesn't
> +  # fit in the limit. https://github.com/NixOS/nix/pull/1085
> +  doCheck = !stdenv.isDarwin;

Ah, but the other tests should remain enabled on Darwin.  I see.  Fixed in 1519ec729895.
