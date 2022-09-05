From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcmi: init at 1.0.0
Date: Mon, 05 Sep 2022 18:16:33 +0000
Message-ID: <189729.rc963081260@nixpkgs.nixlore.dev>
In-Reply-To: <189729.patch.02646c661e46@nixpkgs.nixlore.dev>
References: <189729@nixpkgs.nixlore.dev> <189729.patch.02646c661e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189729#discussion_r963081260
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vcmi/default.nix b/pkgs/games/vcmi/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    qtbase
> +    tbb
> +    zlib
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace Version.cpp.in \
> +      --replace "@GIT_SHA1@" "${src.rev}";

```suggestion
      --subst-var-by GIT_SHA1 "${src.rev}";
```
