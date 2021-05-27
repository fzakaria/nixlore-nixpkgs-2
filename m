From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Thu, 27 May 2021 21:53:50 +0000
Message-ID: <121583.rc640995077@nixpkgs.nixlore.dev>
In-Reply-To: <121583.r651618869@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.r651618869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r640995077
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/default.nix b/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    unzip
> +    nix
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src $out/bin/${pname}
> +    chmod +x $out/bin/${pname}

add `runHook postInstall`
