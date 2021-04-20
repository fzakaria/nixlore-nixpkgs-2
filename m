From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remake: 4.1 -> 4.3
Date: Tue, 20 Apr 2021 19:49:05 +0000
Message-ID: <119737.rc616986946@nixpkgs.nixlore.dev>
In-Reply-To: <119737.patch.42f339e2143d@nixpkgs.nixlore.dev>
References: <119737@nixpkgs.nixlore.dev> <119737.patch.42f339e2143d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119737#discussion_r616986946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/remake/default.nix b/pkgs/development/tools/build-managers/remake/default.nix
> @@ -1,27 +1,40 @@
> [...]
>    ];
>  
> -  buildInputs = [ readline ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  buildInputs = [ readline ] ++
> +      lib.optionals guileSupport [ guile ];

```suggestion
  buildInputs = [ readline ]
    ++ lib.optionals guileSupport [ guile ];
```
