From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add derivation to generate bespoke minimal JRE's
Date: Tue, 03 Nov 2020 16:28:22 +0000
Message-ID: <98383.rc516796762@nixpkgs.nixlore.dev>
In-Reply-To: <98383.rc492044383@nixpkgs.nixlore.dev>
References: <98383@nixpkgs.nixlore.dev> <98383.rc492044383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98383#discussion_r516796762
X-GitHub-Login: roberth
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

I don't know of any better way than a let binding like this.
