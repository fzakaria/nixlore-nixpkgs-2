From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.2.1
Date: Fri, 09 Oct 2020 04:41:53 +0000
Message-ID: <99964.rc502185840@nixpkgs.nixlore.dev>
In-Reply-To: <99964.patch.6a4c1972a222@nixpkgs.nixlore.dev>
References: <99964@nixpkgs.nixlore.dev> <99964.patch.6a4c1972a222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99964#discussion_r502185840
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    opencascade
> +    podofo
> +    python3
> +    sqlite
> +    zeromq
> +  ];
> +
> +  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];

```suggestion
  nativeBuildInputs = [ boost.dev pkgconfig wrapGAppsHook ];
```

Only the boost headers are used, not the library. So we can avoid building it for the target platform. Useful when cross compiling. (The indirect dependency `freeimage` doesn't build for aarch64 so I couldn't try to build this package for aarch64)
