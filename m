From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leo2, statverif: add darwin support
Date: Mon, 06 Mar 2023 18:10:28 +0000
Message-ID: <219836.rc1126839272@nixpkgs.nixlore.dev>
In-Reply-To: <219836.rc1126826807@nixpkgs.nixlore.dev>
References: <219836@nixpkgs.nixlore.dev> <219836.rc1126826807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219836#discussion_r1126839272
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1689,6 +1689,10 @@ in let inherit (pkgs) callPackage; in rec
>  
>    ocamlPackages_4_14 = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.14.nix { });
>  
> +  ocamlPackages_4_14_unsafe_string = mkOcamlPackages (callPackage ../development/compilers/ocaml/4.14.nix {
> +    unsafeStringSupport = true;
> +  });

If they're used similarly to the alias you added, by all means! Specifically named attrs like this make the code clearer IMO.

I think I'd prefer a comment next to the attrs themselves though, not some detached place with a similar topic.
