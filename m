From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.1.3 -> 4.2
Date: Sat, 22 May 2021 12:35:57 +0000
Message-ID: <123901.rc637398910@nixpkgs.nixlore.dev>
In-Reply-To: <123901.patch.3147a7104d15@nixpkgs.nixlore.dev>
References: <123901@nixpkgs.nixlore.dev> <123901.patch.3147a7104d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123901#discussion_r637398910
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -33,24 +36,31 @@ let
> [...]
> +    })
>    ];
>  
>    postPatch = ''
>      substituteInPlace setup.py --replace '/usr/include/security' '${pam}/include/security'
> +    # Newlines get in Xorg arguments, causing it to not start
> +    substituteInPlace xpra/scripts/config.py \
> +      --replace 'xvfb_str += " \\\n    "' 'xvfb_str += " "'

shouldn't that be redundant then?
