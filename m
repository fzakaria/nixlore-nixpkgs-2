From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: 0.15.0 -> 0.15.1
Date: Fri, 03 Feb 2023 16:09:55 +0000
Message-ID: <214385.rc1095979738@nixpkgs.nixlore.dev>
In-Reply-To: <214385.patch.a1aee2918e22@nixpkgs.nixlore.dev>
References: <214385@nixpkgs.nixlore.dev> <214385.patch.a1aee2918e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214385#discussion_r1095979738
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
> @@ -51,11 +56,8 @@ stdenv.mkDerivation rec {
> [...]
>      patchShebangs build-aux
>  
> -    # https://gitlab.freedesktop.org/spice/spice-common/-/issues/5
> -    substituteInPlace subprojects/spice-common/meson.build \
> -      --replace \
> -      "cmd = run_command(python, '-m', module)" \
> -      "cmd = run_command(python, '-c', 'import @0@'.format(module))"
> +    # Why is this up to the packager?

Probably because we remove the `.git` directory.
