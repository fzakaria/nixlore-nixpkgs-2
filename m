From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 16:50:40 +0000
Message-ID: <124866.rc641959642@nixpkgs.nixlore.dev>
In-Reply-To: <124866.rc641948244@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.rc641948244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641959642
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,63 @@
> [...]
> +       eachSystem ["x86_64-linux"] (pkgs: { hello = 42; })
> +       => { hello = { x86_64-linux = 42; }; }
> +  */
> +  eachSystem = systems: f:
> +    let
> +      op = attrs: system:
> +        let
> +          pkgs = nixpkgs.legacyPackages.${system};

Please elaborate, what you mean.
