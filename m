From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundfont-arachno: init at 1.0
Date: Fri, 13 Oct 2023 12:15:58 +0000
Message-ID: <258963.rc1358182694@nixpkgs.nixlore.dev>
In-Reply-To: <258963.r1676355097@nixpkgs.nixlore.dev>
References: <258963@nixpkgs.nixlore.dev> <258963.r1676355097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258963#discussion_r1358182694
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/soundfonts/arachno/default.nix b/pkgs/data/soundfonts/arachno/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "https://www.dropbox.com/s/2rnpya9ecb9m4jh/arachno-soundfont-${builtins.replaceStrings ["."] [""] version}-sf2.zip";
> +    sha256 = "sha256-Z5ETe0AKPCi4KlM2xOlNcyQn1xvCuor3S/tcrF+AwNQ=";
> +    stripRoot = false;
> +  };
> +
> +  installPhase = ''
> +    install -Dm644 Arachno*.sf2 $out/share/soundfonts/arachno.sf2
> +  '';

Remember the hooks: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

Also, changed `m644` -> `m444`, as it doesn't need write permissions in the nix store. It's still gonna be read only.

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm444 Arachno*.sf2 $out/share/soundfonts/arachno.sf2
    
    runHook postInstall
  '';
```
