From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Fri, 08 Jul 2022 17:55:25 +0000
Message-ID: <180557.rc917031366@nixpkgs.nixlore.dev>
In-Reply-To: <180557.rc917017759@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev> <180557.rc917017759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#discussion_r917031366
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

Eh, decided that its not that difficult so I might as well do a benchmark right now:
![image](https://user-images.githubusercontent.com/23264966/178044863-e503cdda-7c6d-4e22-9326-74ef993b8b1c.png)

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


      packages.${system} = {
        direct = pkgs.ruby;
        extends = (pkgs.extend (final: prev: { a = prev.ruby; })).a;
      };
    };
}
```

That's 17% increase in thunks. We probably could do better.
