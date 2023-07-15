From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Sat, 15 Jul 2023 19:08:58 +0000
Message-ID: <205407.rc1264530114@nixpkgs.nixlore.dev>
In-Reply-To: <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev> <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#discussion_r1264530114
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postBuild = ''
> +    make -C thirdparty install
> +  '';
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    mkdir -p $doc $out/{bin,lib}

```suggestion
    mkdir -p $doc/${pname}/example $out/{bin,lib}
```
