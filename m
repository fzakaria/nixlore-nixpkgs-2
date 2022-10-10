From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatk: add java and python to PATH
Date: Mon, 10 Oct 2022 14:18:40 +0000
Message-ID: <191548.rc991341753@nixpkgs.nixlore.dev>
In-Reply-To: <191548.patch.2ce78bd571a7@nixpkgs.nixlore.dev>
References: <191548@nixpkgs.nixlore.dev> <191548.patch.2ce78bd571a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191548#discussion_r991341753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/gatk/default.nix b/pkgs/applications/science/biology/gatk/default.nix
> @@ -8,10 +8,18 @@ stdenv.mkDerivation rec {
> [...]
> -    install -m755 -D $src/gatk-package-${version}-local.jar $out/bin/
> +    cp $src/gatk-package-${version}-local.jar $out/bin/
> +    cp $src/gatk-package-${version}-spark.jar $out/bin/
> +    cp $src/gatk $out/bin/
> +  '';
> +  postFixup = ''
> +    wrapProgram $out/bin/gatk --prefix PATH : ${lib.makeBinPath [ jre python3 ]}
>    '';

```suggestion
  buildInputs = [ python3 ];

  installPhase = ''
    install -dm755 -D $src/gatk-package-${version}-local.jar $out/bin/
    install -dm755 -D $src/gatk-package-${version}-spark.jar $out/bin/
    install -dm755 -D $src/gatk $out/bin/
  '';

  postFixup = ''
    wrapProgram $out/bin/gatk --prefix PATH : ${lib.makeBinPath [ jre ]}
  '';
```
That should already be enough.
