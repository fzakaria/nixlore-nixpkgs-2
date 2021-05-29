From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 14:58:16 +0000
Message-ID: <124866.rc641948244@nixpkgs.nixlore.dev>
In-Reply-To: <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641948244
X-GitHub-Login: roberth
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

This doesn't solve the general "problem" of getting things out of a flake. `nixpkgs` isn't supposed to be that different from other flakes. You could depend on two versions of nixpkgs simultaneously, etc.

What if we work with `self` instead and do this for all `self.inputs`?
