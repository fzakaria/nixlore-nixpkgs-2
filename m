From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] tix: fix build on darwin
Date: Thu, 23 Sep 2021 09:17:37 +0000
Message-ID: <139114.rc714615243@nixpkgs.nixlore.dev>
In-Reply-To: <139114.patch.a86e1f5dac8a@nixpkgs.nixlore.dev>
References: <139114@nixpkgs.nixlore.dev> <139114.patch.a86e1f5dac8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139114#discussion_r714615243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tk/8.6.nix b/pkgs/development/libraries/tk/8.6.nix
> @@ -7,6 +14,16 @@ callPackage ./generic.nix (args // {
> [...]
> +    # https://core.tcl-lang.org/tk/info/dba9f5ce3b
> +    (fetchpatch {
> +      name = "module_scope.patch";
> +      url = "https://core.tcl-lang.org/tk/vpatch?from=ef6c6960c53ea30c&to=9b8aa74eebed509a";
> +      extraPrefix = "";
> +      sha256 = "0crhf4zrzdpc1jdgyv6l6mxqgmny12r3i39y1i0j8q3pbqkd04bv";
> +    })
> +  ];

This shouldn't break Linux, right? If so don't apply it conditionally.
