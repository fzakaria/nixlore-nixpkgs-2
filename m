From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: Parallelize + separate compilers & libs
Date: Tue, 16 May 2023 00:36:06 +0000
Message-ID: <231894.rc1194481113@nixpkgs.nixlore.dev>
In-Reply-To: <231894.patch.5b2b3950f066@nixpkgs.nixlore.dev>
References: <231894@nixpkgs.nixlore.dev> <231894.patch.5b2b3950f066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231894#discussion_r1194481113
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
> @@ -28,162 +34,195 @@ let
> [...]
> +    "-D" "HAVE_CONFIG_H=1"
> +    "-I" "${srcPrefix}/include"
> +    "-I" "${srcPrefix}/include/linux/x86"
> +  ];
> +
> +  CC = toString ([ cc ] ++ ccArgs);
> +
>    replaceExt = ext: source:

Is `replaceExt` still needed?
