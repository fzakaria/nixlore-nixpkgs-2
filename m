From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: 0.15.0 -> 0.15.1
Date: Fri, 03 Feb 2023 16:13:30 +0000
Message-ID: <214385.rc1095985061@nixpkgs.nixlore.dev>
In-Reply-To: <214385.rc1095979738@nixpkgs.nixlore.dev>
References: <214385@nixpkgs.nixlore.dev> <214385.rc1095979738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214385#discussion_r1095985061
X-GitHub-Login: Atemu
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

I think they have special release scripts where they put things like this in the tarball. I'd rather they simply record the current version somewhere in the repo and bump that on every release.
