From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: strip libraries
Date: Tue, 09 Mar 2021 13:32:50 +0000
Message-ID: <115523.rc590371074@nixpkgs.nixlore.dev>
In-Reply-To: <115523.patch.d3e904068665@nixpkgs.nixlore.dev>
References: <115523@nixpkgs.nixlore.dev> <115523.patch.d3e904068665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115523#discussion_r590371074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -1,19 +1,33 @@
> [...]
> -  '';
> +  } (''
> +      jlink ${toString(jlinkOptions)} --module-path ${jdk}/lib/openjdk/jmods --add-modules ${lib.concatStringsSep "," modules} --output $out
> +      ''
> +      + lib.optionalString strip ''
> +          strip -p --strip-unneeded $out/lib/*.so $out/lib/server/*.so
> +      ''
> +      + ''

```suggestion
      '' + lib.optionalString strip ''
          strip -p --strip-unneeded $out/lib/*.so $out/lib/server/*.so
      '' + ''
```
