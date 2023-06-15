From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix-ld: 1.1.0 -> 1.2.1
Date: Thu, 15 Jun 2023 05:20:14 +0000
Message-ID: <237793.rc1230445985@nixpkgs.nixlore.dev>
In-Reply-To: <237793.rc1229918319@nixpkgs.nixlore.dev>
References: <237793@nixpkgs.nixlore.dev> <237793.rc1229918319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237793#discussion_r1230445985
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
> @@ -2,15 +2,14 @@
> [...]
> -
>    nix-ld-libraries = pkgs.buildEnv {
>      name = "lb-library-path";
>      pathsToLink = [ "/lib" ];
>      paths = map lib.getLib cfg.libraries;
> +    # TODO make glibc here configurable?
> +    postBuild = ''
> +      ln -s "$(cat '${pkgs.stdenv.cc}/nix-support/dynamic-linker')" $out/share/nix-ld/lib/ld.so

That's a new one, I wasn't aware of.
