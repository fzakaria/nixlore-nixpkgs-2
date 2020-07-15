From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Wed, 15 Jul 2020 14:58:46 +0000
Message-ID: <90061.rc455120204@nixpkgs.nixlore.dev>
In-Reply-To: <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r455120204
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "spigot";
> +  version = "20200101";
> +  src = fetchgit {
> +    url = "https://git.tartarus.org/simon/spigot.git";
> +    rev = "b1b0b20";

Oh, I had assumed that upstream had git tags for their releases. Most projects have that (e.g. a tag `v20200101` pointing to the right rev). Without tags, the original argument for moving to `fetchgit` isn't really valid anymore. We need to look up the right commit hash when updating, so automatic updates won't work. That's unfortunate.

You can stay with `fetchgit` or revert to `fetchurl`, whatever you prefer. If you stay with `fetchgit`, please use a fully-qualified rev though (not a shortened one). If you want to go the extra mile, contact the upstream maintainer and ask them nicely if they would consider adding tags for releases.
