From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk: fix ``exec wish8.6: not found`` in demos/hello
Date: Tue, 20 Apr 2021 16:44:03 +0000
Message-ID: <119917.rc616862235@nixpkgs.nixlore.dev>
In-Reply-To: <119917.patch.390b3b192d69@nixpkgs.nixlore.dev>
References: <119917@nixpkgs.nixlore.dev> <119917.patch.390b3b192d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119917#discussion_r616862235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
> @@ -16,6 +16,17 @@ stdenv.mkDerivation {
> [...]
> +    substituteInPlace library/demos/hello --replace "exec wish" "exec $out/bin/wish"
> +    substituteInPlace library/demos/browse --replace "exec wish" "exec $out/bin/wish"
> +    substituteInPlace library/demos/ixset --replace "exec wish" "exec $out/bin/wish"
> +    substituteInPlace library/demos/rolodex --replace "exec wish" "exec $out/bin/wish"
> +    substituteInPlace library/demos/tcolor --replace "exec wish" "exec $out/bin/wish"
> +    substituteInPlace library/demos/timer --replace "exec wish" "exec $out/bin/wish"
> +    substituteInPlace library/demos/widget --replace "exec wish" "exec $out/bin/wish"
> +    substituteInPlace library/demos/rmt --replace "exec wish" "exec $out/bin/wish"

Please use ``for f in ...`` instead.
