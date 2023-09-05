From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciiquarium-transparent: init at unstable-2023-02-19
Date: Tue, 05 Sep 2023 18:24:13 +0000
Message-ID: <253439.rc1316248830@nixpkgs.nixlore.dev>
In-Reply-To: <253439.patch.5b37c583a2f1@nixpkgs.nixlore.dev>
References: <253439@nixpkgs.nixlore.dev> <253439.patch.5b37c583a2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253439#discussion_r1316248830
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciiquarium-transparent/package.nix b/pkgs/by-name/as/asciiquarium-transparent/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +  nativeBuildInputs = [makeWrapper];
> +  buildInputs = [perlPackages.perl];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp asciiquarium $out/bin/asciiquarium
> +    wrapProgram $out/bin/asciiquarium --set PERL5LIB ${perlPackages.makeFullPerlPath [perlPackages.TermAnimation]}
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp asciiquarium $out/bin/asciiquarium
    wrapProgram $out/bin/asciiquarium --set PERL5LIB ${perlPackages.makeFullPerlPath [perlPackages.TermAnimation]}
    runHook postInstall
  '';
```
