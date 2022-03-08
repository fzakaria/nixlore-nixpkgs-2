From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafdrop: init at 3.29.0
Date: Tue, 08 Mar 2022 18:01:48 +0000
Message-ID: <162742.rc821930054@nixpkgs.nixlore.dev>
In-Reply-To: <162742.patch.d65b49ba7c1d@nixpkgs.nixlore.dev>
References: <162742@nixpkgs.nixlore.dev> <162742.patch.d65b49ba7c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162742#discussion_r821930054
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kafdrop/default.nix b/pkgs/development/tools/misc/kafdrop/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +  installPhase =''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/java
> +    mv target/${pname}-${version}.jar $out/share/java/
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +        --add-flags "-jar $out/share/java/${pname}-${version}.jar"
> +                '';

```suggestion
      --add-flags "-jar $out/share/java/${pname}-${version}.jar"
    '';
```
We use 2 space indentation.
