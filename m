From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktfmt: init at 0.46
Date: Thu, 21 Sep 2023 03:46:15 +0000
Message-ID: <256117.rc1332406085@nixpkgs.nixlore.dev>
In-Reply-To: <256117.r1636832585@nixpkgs.nixlore.dev>
References: <256117@nixpkgs.nixlore.dev> <256117.r1636832585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256117#discussion_r1332406085
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ktfmt/default.nix b/pkgs/development/tools/ktfmt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm644 core/target/ktfmt-*-jar-with-dependencies.jar $out/share/ktfmt/ktfmt.jar
> +
> +    makeWrapper ${jre}/bin/java $out/bin/ktfmt \
> +      --add-flags "-jar $out/share/ktfmt/ktfmt.jar"
> +  '';

```suggestion

  runHook postInstall
  '';
```
