From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pin nixpkgs registry to pkgs.path via nix.settings.registry
Date: Mon, 26 Sep 2022 17:34:38 +0000
Message-ID: <189113.rc980326679@nixpkgs.nixlore.dev>
In-Reply-To: <189113.patch.c40da01e17c9@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev> <189113.patch.c40da01e17c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113#discussion_r980326679
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
> @@ -31,6 +31,7 @@ let
>  in
>  
>  {
> +  nix.registry.nixpkgs.flake.outPath = pkgs.path;

```suggestion
  nix.registry.nixpkgs.flake.outPath = builtins.path { name = "source"; path = pkgs.path; };
```

For me, my remark about normalizing the path name still applies. Happens if nixpkgs is in a weird location.
