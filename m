From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add derivation to generate bespoke minimal JRE's
Date: Mon, 21 Sep 2020 13:29:03 +0000
Message-ID: <98383.rc492044383@nixpkgs.nixlore.dev>
In-Reply-To: <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
References: <98383@nixpkgs.nixlore.dev> <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98383#discussion_r492044383
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -0,0 +1,19 @@
> [...]
> +    passthru = {
> +      home = "${jre}";
> +    };
> +  }   ''
> +      jlink --module-path ${jdk}/lib/openjdk/jmods --add-modules ${lib.concatStringsSep "," modules} --output $out
> +      patchelf --shrink-rpath $out/bin/* $out/lib/jexec $out/lib/jspawnhelper $out/lib/*.so $out/lib/*/*.so
> +  '';
> +in jre

why have this `let ... in jre` structure and not just `runCommand`?
