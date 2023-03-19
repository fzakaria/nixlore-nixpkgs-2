From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_7: 7.0.201 -> 7.0.202
Date: Sun, 19 Mar 2023 15:58:24 +0000
Message-ID: <221518.rc1141401172@nixpkgs.nixlore.dev>
In-Reply-To: <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
References: <221518@nixpkgs.nixlore.dev> <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221518#discussion_r1141401172
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -29,6 +29,11 @@ assert lib.assertMsg ((builtins.length packages) > 0)
>          --prefix LD_LIBRARY_PATH : ${cli.icu}/lib
>      '';
>      passthru = {
> -      inherit (cli) icu packages;
> +      inherit (cli) icu;
> +
> +      versions = lib.lists.map (p: p.version) dotnetPackages;
> +      packages = lib.filter (p: p != null) (lib.lists.map (p: p.packages) dotnetPackages);

```suggestion
      versions = lib.catAttrs "version" dotnetPackages;
      packages = lib.remove null (lib.catAttrs "packages" dotnetPackages);
```
