From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: virt-manager: enable aarch64-darwin
Date: Wed, 30 Jun 2021 23:52:42 +0000
Message-ID: <128767.rc661881543@nixpkgs.nixlore.dev>
In-Reply-To: <128767.patch.d2f4b8e72266@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev> <128767.patch.d2f4b8e72266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767#discussion_r661881543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -87,6 +86,11 @@ stdenv.mkDerivation rec {
>      };
>    };
>  
> +  mesonFlags = [
> +  ] ++ lib.optional stdenv.isDarwin [
> +    "-D_b_symbolic_functions=false"
> +  ];

```suggestion
  mesonFlags = lib.optionals stdenv.isDarwin [
    "-D_b_symbolic_functions=false"
  ];
```
