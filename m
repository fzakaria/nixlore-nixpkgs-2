From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Fri, 08 Jul 2022 18:11:55 +0000
Message-ID: <180557.rc917041738@nixpkgs.nixlore.dev>
In-Reply-To: <180557.rc917017759@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev> <180557.rc917017759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#discussion_r917041738
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -7,5 +7,32 @@
> [...]
> +
> +    Example:
> +      evalOverlay (final: prev: { a = 42; })
> +      => { a = 42 }
> +  */
> +  callOverlay = overlay:
> +    let
> +      result = overlay (pkgs.extend overlay) pkgs;

Alright, i think i figured it out:
```
✦ ~/test-flake
❯ nix build .\#direct && jq .nrThunks stats.json
226531

✦ ~/test-flake
❯ nix build .\#liteBenchmark && jq .nrThunks stats.json
226534 # 3 thunks increase
```

Test scenario:
```nix
{
  inputs.nixpkgs.url = github:gytis-ivaskevicius/nixpkgs/10e0ac7e0a764e64f967d78869671dda37001160;

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = let

        liteOverlay = pkgs: fn: let
        newPkgs = fn newPkgs pkgs // {pkgs = newPkgs; callPackage = pkgs.lib.callPackageWith newPkgs; };
        in fn newPkgs pkgs;
        #in newPkgs;

      in {
        direct = pkgs.ruby;
        liteBenchmark = (liteOverlay pkgs (final: prev: { a = prev.ruby; })).a;
        extends = (pkgs.extend (final: prev: { a = prev.ruby; })).pkgs.pkgs.pkgs.callPackage ({a}: a){};
        lite = (liteOverlay pkgs (final: prev: { a = prev.ruby; })).pkgs.pkgs.pkgs.callPackage ({a}: a){};
      };
    };
}
```
