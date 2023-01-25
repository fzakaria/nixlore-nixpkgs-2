From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Wed, 25 Jan 2023 16:15:45 +0000
Message-ID: <162385.rc1086849194@nixpkgs.nixlore.dev>
In-Reply-To: <162385.patch.376e9ceeadc4@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.patch.376e9ceeadc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r1086849194
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ott/default.nix b/pkgs/applications/science/logic/ott/default.nix
> @@ -11,8 +11,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-GzeEiok5kigcmfqf/K/UxvlKkl55zy0vOyiRZ2HyMiE=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config opaline ];
> -  buildInputs = with ocamlPackages; [ ocaml findlib ocamlgraph ];
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ pkg-config opaline ocaml ];

Something like

```suggestion
  nativeBuildInputs = [ pkg-config opaline ] ++ with ocamlPackages; [ ocaml ];
```
