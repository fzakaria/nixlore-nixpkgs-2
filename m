From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_7: 7.0.201 -> 7.0.202
Date: Sun, 19 Mar 2023 16:01:42 +0000
Message-ID: <221518.rc1141401722@nixpkgs.nixlore.dev>
In-Reply-To: <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
References: <221518@nixpkgs.nixlore.dev> <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221518#discussion_r1141401722
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -42,10 +42,10 @@ let
>      sdk = ".NET SDK ${version}";
>    };
>  
> -  packageDeps = mkNugetDeps {
> +  packageDeps = if pname == "dotnet-sdk" then mkNugetDeps {

```suggestion
  packageDeps = if type == "sdk" then mkNugetDeps {
```
Makes the intent of this check more clear. This is also  the check used by the `updateScript`.
