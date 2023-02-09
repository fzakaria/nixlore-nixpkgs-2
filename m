From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Thu, 09 Feb 2023 16:09:45 +0000
Message-ID: <215482.rc1101703703@nixpkgs.nixlore.dev>
In-Reply-To: <215482.patch.0ca947e125c5@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.patch.0ca947e125c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1101703703
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -1,9 +1,18 @@
> [...]
> -}
> +let
> +  allK3s = with pkgs; [
> +    k3s_1_23
> +    k3s_1_24
> +    k3s_1_25
> +    k3s_1_26
> +  ];

```suggestion
  allK3s = {
    inherit (pkgs)
      k3s
      k3s_1_23
      k3s_1_24
      k3s_1_25
      k3s_1_26
    ;
  };
```
