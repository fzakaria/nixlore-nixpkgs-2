From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Tue, 14 Jul 2020 21:07:03 +0000
Message-ID: <90061.rc454645548@nixpkgs.nixlore.dev>
In-Reply-To: <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r454645548
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "0cf9h6x2n016ngy5qx53kkmgi4v8a3zinmh534j4gafmmzap061s";
> +  };
> +
> +  configureFlags = [ "--with-gmp" ];
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  nativeBuildInputs = [
> +    # Tools

The comment doesn't really explain anything. Again, is this necessary? All the basic compilation steps and deps should "just work", you probably don't have to reference `buildPackages` in a simple, well-behaved derivation.
