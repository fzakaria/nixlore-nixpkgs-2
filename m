From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvd: use `finalAttrs` pattern, add `meta.mainProgram`, reformat
Date: Thu, 17 Aug 2023 11:34:15 +0000
Message-ID: <249725.rc1297093467@nixpkgs.nixlore.dev>
In-Reply-To: <249725.patch.fbedb8d6e013@nixpkgs.nixlore.dev>
References: <249725@nixpkgs.nixlore.dev> <249725.patch.fbedb8d6e013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249725#discussion_r1297093467
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nvd/default.nix b/pkgs/tools/package-management/nvd/default.nix
> @@ -1,19 +1,28 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "nvd";
>    version = "0.2.3";
>  
>    src = fetchFromGitLab {
>      owner = "khumba";
>      repo = pname;

```suggestion
    repo = finalAttrs.pname;
```

I guess it should be like that
