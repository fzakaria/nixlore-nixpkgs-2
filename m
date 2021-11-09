From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Tue, 09 Nov 2021 17:11:00 +0000
Message-ID: <142153.rc745833401@nixpkgs.nixlore.dev>
In-Reply-To: <142153.rc739811029@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.rc739811029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r745833401
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
> @@ -1,28 +1,70 @@
> [...]
> +    uvicorn
> +  ];
>  
> -  # The travis build fails since the migration from multiprocessing to threading for hosting the API under test.
> -  # OSError: [Errno 98] Address already in use
> -  doCheck = false;
> +  disabledTestPaths = [
> +    # nuts not packaged

If it's only for tests, I would say it's not worth the constant maintenance burden of maintaining the package.
