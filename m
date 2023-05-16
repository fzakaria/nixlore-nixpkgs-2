From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: Parallelize + separate compilers & libs
Date: Tue, 16 May 2023 04:31:12 +0000
Message-ID: <231894.rc1194593717@nixpkgs.nixlore.dev>
In-Reply-To: <231894.rc1194481113@nixpkgs.nixlore.dev>
References: <231894@nixpkgs.nixlore.dev> <231894.rc1194481113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231894#discussion_r1194593717
X-GitHub-Login: Ericson2314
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

pushed a thing for this, feel free to mark resolved iff you think that addresses it.
