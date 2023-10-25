From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Wed, 25 Oct 2023 12:21:06 +0000
Message-ID: <260240.rc1371664237@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.614e7213777c@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.614e7213777c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1371664237
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seclists/package.nix b/pkgs/by-name/se/seclists/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-dR48TxMGjUU++J4I0q7dL79LJJ53dh8IASp+inGKnmg=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/wordlists/seclists
> +    find . -maxdepth 1 -type d -regextype posix-extended -regex '^./[A-Z].*' -exec cp -R {} $out/share/wordlists/seclists \;
> +    find $out/share/wordlists/seclists -name "*.md" -delete
> +  '';

Added runHooks

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/share/wordlists/seclists
    find . -maxdepth 1 -type d -regextype posix-extended -regex '^./[A-Z].*' -exec cp -R {} $out/share/wordlists/seclists \;
    find $out/share/wordlists/seclists -name "*.md" -delete
    
    runHook postInstall
  '';
```
