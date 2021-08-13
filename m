From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 0.3.0 -> 0.4.0
Date: Fri, 13 Aug 2021 21:12:26 +0000
Message-ID: <133799.rc688783403@nixpkgs.nixlore.dev>
In-Reply-To: <133799.patch.4b818d89d2d6@nixpkgs.nixlore.dev>
References: <133799@nixpkgs.nixlore.dev> <133799.patch.4b818d89d2d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133799#discussion_r688783403
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -1,20 +1,27 @@
> [...]
> -  cargoSha256 = "sha256-l3Ikr4IyUsHItJIC4BaIZZb6vio3bchumbbPI+nxIjQ=";
> +  cargoSha256 = "sha256-sqXPgtLMXa3kMQlnw2xDBEsVfjeRXO6Zp6NEFS/0h20=";
>  
> -  cargoBuildFlags = [ "--features embed_runtime" ];
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    install -Dm644 runtime $out/lib/

```suggestion
    mkdir -p $out/lib
    cp -r runtime $out/lib
```
i dont remember the correct install command for directories
