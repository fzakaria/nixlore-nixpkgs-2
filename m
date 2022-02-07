From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 17:03:49 +0000
Message-ID: <155108.rc800869201@nixpkgs.nixlore.dev>
In-Reply-To: <155108.rc800254503@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.rc800254503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800869201
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    })
> +    (fetchurl {
> +      url = "https://github.com/Xyce/Xyce_Regression/archive/refs/tags/Release-${version}.tar.gz";
> +      sha256 = "00wy2kyvbsyn6gfy42lrkzvgfq9k89hli3ryckywj6p1kcwnvdn9";
> +    })
> +  ];
> +
> +  sourceRoot = with builtins; "./Xyce-${substring 0 7 (head srcs).rev}";

I'm wondering what's the reason for having a version of `substring` in lib. Is it more efficient than the one in builtins?
