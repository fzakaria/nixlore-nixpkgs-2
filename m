From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 3.7 -> 3.9.1
Date: Sun, 13 Jun 2021 08:39:16 +0000
Message-ID: <126538.rc650491493@nixpkgs.nixlore.dev>
In-Reply-To: <126538.rc650409138@nixpkgs.nixlore.dev>
References: <126538@nixpkgs.nixlore.dev> <126538.rc650409138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126538#discussion_r650491493
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
> @@ -4,22 +4,23 @@
> [...]
> +    sha256 = "0b207l3dnkpixjhxzis77cfhwd5mjiwrmj8cngxpx2wl1i83xw54";
>    };
>  
>    pythonPaths = [ cryptography pyyaml requests ];
> -  buildInputs = [ python perl nose mock python-dateutil setuptools ] ++ pythonPaths;
> +  buildInputs = [ python perl mock python-dateutil setuptools ] ++ pythonPaths;
>    nativeBuildInputs = [ gitMinimal zip makeWrapper ];
> +  checkInputs = [ nose pytest ];

I don't think so, currently it uses the upstream test script that says it runs 105 tests. With `pytestCheckHook` it reports running only 98 tests. They seem to be migrating more and more to pure pytest so perhaps in the future the hook can be used.
