From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: allow cross-compilation
Date: Wed, 23 Feb 2022 02:01:13 +0000
Message-ID: <161176.rc812506014@nixpkgs.nixlore.dev>
In-Reply-To: <161176.patch.1986e432438e@nixpkgs.nixlore.dev>
References: <161176@nixpkgs.nixlore.dev> <161176.patch.1986e432438e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161176#discussion_r812506014
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  preBuild = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    substituteInPlace Makefile --replace 'shell pkg-config' 'shell ${stdenv.hostPlatform.config}-pkg-config'
> +  '';
> +
>    preInstall = ''
>      export PREFIX=$out
>    '';

```suggestion
  installFlags = [ "PREFIX=$(out)" ];
```

you can add this to the same commit
