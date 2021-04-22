From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: strip libraries
Date: Thu, 22 Apr 2021 19:31:15 +0000
Message-ID: <115523.rc618683174@nixpkgs.nixlore.dev>
In-Reply-To: <115523.rc618625844@nixpkgs.nixlore.dev>
References: <115523@nixpkgs.nixlore.dev> <115523.rc618625844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115523#discussion_r618683174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -1,19 +1,34 @@
> [...]
> +    dontInstall = true;
> +
>      passthru = {
>        home = "${jre}";
>      };
> -  }   ''
> -      jlink --module-path ${jdk}/lib/openjdk/jmods --add-modules ${lib.concatStringsSep "," modules} --output $out
> -      patchelf --shrink-rpath $out/bin/* $out/lib/jexec $out/lib/jspawnhelper $out/lib/*.so $out/lib/*/*.so

Yeah I respect that.
