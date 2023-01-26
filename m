From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttfb: init at 1.6.0
Date: Thu, 26 Jan 2023 17:40:37 +0000
Message-ID: <212636.rc1088152921@nixpkgs.nixlore.dev>
In-Reply-To: <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
References: <212636@nixpkgs.nixlore.dev> <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212636#discussion_r1088152921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ttfb/default.nix b/pkgs/development/tools/ttfb/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # The bin feature activates all dependencies of the binary. Otherwise,
> +  # only the library is build.
> +  buildFeatures = ["bin"];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];

```suggestion
  buildInputs = [ openssl ]
    ++ lib.optional student.isDarwin darwin.apple_sdk.frameworks.Security
```

I hope this already fixes the Darwin build.
