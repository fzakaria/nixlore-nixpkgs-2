From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 27 Jul 2022 23:37:29 +0000
Message-ID: <183099.rc931662745@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.2e61922fc255@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.2e61922fc255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r931662745
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/pyocd/default.nix b/pkgs/development/embedded/pyocd/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    natsort
> +    prettytable
> +    pyelftools
> +    pylink-square
> +    pyusb
> +    pyyaml
> +    typing-extensions
> +  ];

```suggestion
  ] ++ lib.optionals (!stdenv.isLinux) [
    hidapi
  ];
```

...and obviously also add it to the args at the top.
