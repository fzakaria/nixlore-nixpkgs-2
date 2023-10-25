From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Wed, 25 Oct 2023 12:19:59 +0000
Message-ID: <260240.rc1371662384@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.f32c2fd32c18@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.f32c2fd32c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1371662384
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockyou/package.nix b/pkgs/by-name/ro/rockyou/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  unpackCmd = ''
> +    mkdir src
> +    gzip -dc ${src} > src/rockyou.txt
> +  '';
> +
> +  installPhase = ''
> +    install -m 444 -D rockyou.txt $out/share/wordlists/rockyou.txt
> +  '';

Added runHooks

```suggestion
  installPhase = ''
    runHook preInstall
    install -m 444 -D rockyou.txt $out/share/wordlists/rockyou.txt
    runHook postInstall
  '';
```
