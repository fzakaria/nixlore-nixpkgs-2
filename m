From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didyoumean: init at 1.1.0
Date: Thu, 21 Apr 2022 15:21:43 +0000
Message-ID: <169146.rc855308284@nixpkgs.nixlore.dev>
In-Reply-To: <169146.patch.dcf8b95055b9@nixpkgs.nixlore.dev>
References: <169146@nixpkgs.nixlore.dev> <169146.patch.dcf8b95055b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169146#discussion_r855308284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/didyoumean/default.nix b/pkgs/tools/misc/didyoumean/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "didyoumean";
> +    rev = "v${version}";
> +    sha256 = "sha256-t2bmvz05vWIxQhC474q/9uky1kAQoFN8Z+qflw5Vj68=";
> +  };
> +
> +  cargoSha256 = "sha256-4DbziI9enib4pm9/P4WEu15glIxtejaV2GCqbzuxxyw=";
> +
> +  buildInputs = lib.optional stdenv.isLinux [ xorg.libxcb ]

Be explicit.

```suggestion
  buildInputs = lib.optional stdenv.isLinux [ libxcb ]
```
