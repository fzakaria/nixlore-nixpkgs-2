From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM: Move aliases to aliases.nix and switch to llvmPackages_latest
Date: Tue, 30 Mar 2021 15:13:28 +0000
Message-ID: <118076.rc604191465@nixpkgs.nixlore.dev>
In-Reply-To: <118076.rc604175210@nixpkgs.nixlore.dev>
References: <118076@nixpkgs.nixlore.dev> <118076.rc604175210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118076#discussion_r604191465
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2536,7 +2538,9 @@ in
>  
>    grim = callPackage ../tools/graphics/grim { };
>  
> -  gringo = callPackage ../tools/misc/gringo { };
> +  gringo = callPackage ../tools/misc/gringo {
> +    inherit (pkgs.llvmPackages) libcxx;

Yes, I considered that but I'm not sure if it's worth it as `discord/base.nix` is called indirectly through `discord/default.nix` (and that way it's implemented might make this a bit tricky but it should be doable if necessary).
