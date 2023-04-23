From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] hexdiff: init at unstable-2018-01-24
Date: Sun, 23 Apr 2023 02:24:13 +0000
Message-ID: <227680.rc1174494427@nixpkgs.nixlore.dev>
In-Reply-To: <227680.r1396822131@nixpkgs.nixlore.dev>
References: <227680@nixpkgs.nixlore.dev> <227680.r1396822131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227680#discussion_r1174494427
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexdiff/default.nix b/pkgs/tools/misc/hexdiff/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256-G6Qi7e4o+0ahcslJ8UfJrdoc8NNkY+nl6kyDlkJCo9I=";
> +  };
> +
> +  buildPhase = "$CC -o ${pname} ${pname}.c";
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${pname} $out/bin/${pname}
> +  '';

```suggestion

  installPhase = ''
    runHook preInstall
    
    install -D hexdiff  -t $out/bin/
    
    runHook postInstall
  '';
```
