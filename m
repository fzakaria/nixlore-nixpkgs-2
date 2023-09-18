From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 08:08:35 +0000
Message-ID: <255738.rc1328374708@nixpkgs.nixlore.dev>
In-Reply-To: <255738.patch.44f22143b7cb@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev> <255738.patch.44f22143b7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#discussion_r1328374708
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outputcheck/package.nix b/pkgs/by-name/ou/outputcheck/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-QAlX+dmDKawnEzxtn9TToEmsA9jjzwO04l4bLM3fR/g=";
> +  };
> +
> +  postPatch = ''
> +    echo ${version} > RELEASE-VERSION
> +  '';
> +

You would do something like this: 
```suggestion
  checkPhase = ''
    # you put a shell script here which executes the tests
    # since this is very project specific there is no default thing I can provide you with
  '';
```
