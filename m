From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.palace: init at 0.2.5
Date: Mon, 02 Aug 2021 09:21:15 +0000
Message-ID: <131973.rc680812182@nixpkgs.nixlore.dev>
In-Reply-To: <131973.patch.9ce1327fdaea@nixpkgs.nixlore.dev>
References: <131973@nixpkgs.nixlore.dev> <131973.patch.9ce1327fdaea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131973#discussion_r680812182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/palace/default.nix b/pkgs/development/python-modules/palace/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ cython ];
> +  propagatedBuildInputs = [ alure2 ] ++ lib.optionals (pythonOlder "3.8") [
> +    typing-extensions
> +  ];

```suggestion
  propagatedBuildInputs = [ alure2 ]
    ++ lib.optionals (pythonOlder "3.8") [
    typing-extensions
  ];
```
