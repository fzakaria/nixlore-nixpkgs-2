From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Sat, 16 Jul 2022 22:23:43 +0000
Message-ID: <163964.rc922727011@nixpkgs.nixlore.dev>
In-Reply-To: <163964.rc922724470@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.rc922724470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r922727011
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/strictdoc/default.nix b/pkgs/applications/science/engineering/strictdoc/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    homepage = "https://github.com/strictdoc-project/strictdoc";
> +    changelog = "https://github.com/strictdoc-project/strictdoc/releases";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ yuu ];
> +    # pyopenssl, a python dependency, is broken for darwin-aarch64.
> +    # https://github.com/NixOS/nixpkgs/issues/175875
> +    # https://github.com/pyca/pyopenssl/issues/873
> +    broken = stdenv.isDarwin && stdenv.isAarch64;

i did that because i thought then ofborg would skip the build for darwin-aarch64, but in the end it didn't make a difference
