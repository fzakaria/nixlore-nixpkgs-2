From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 02:45:03 +0000
Message-ID: <99604.rc499323544@nixpkgs.nixlore.dev>
In-Reply-To: <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499323544
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  mesonBuildType = "release";
> +
> +  postInstall = ''
> +    mkdir -p $contrib/share/cagebreak
> +    cp $src/examples/config $contrib/share/cagebreak/config
> +  '';
> +
> +  postFixup = stdenv.lib.optionalString (xwayland != null) ''

do you know where in the code it wants to call the binary? It would be best if they didn't try to look for it from `PATH` since it's done with conditional compilation anyways (and not just a runtime optional feature).
They could use `find_program` for it and then generate a header.
