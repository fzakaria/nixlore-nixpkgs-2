From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Wed, 25 Jan 2023 17:06:45 +0000
Message-ID: <205407.rc1086917858@nixpkgs.nixlore.dev>
In-Reply-To: <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev> <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#discussion_r1086917858
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  postBuild = ''
> +    cd "thirdparty"
> +    make install-smlnj-lib
> +    make install-mlyacc-lib
> +    cd ".."
> +  '';

```suggestion
  postBuild = ''
    make -C thirdparty install
  '';
```

Should be enough? This mirrors https://github.com/minoki/LunarML/blob/44d097e665ee16a77f00410b501f7e19858ff4fe/.github/workflows/ci.yaml#L30
