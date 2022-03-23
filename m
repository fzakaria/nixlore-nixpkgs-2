From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Wed, 23 Mar 2022 16:52:38 +0000
Message-ID: <165472.rc833500967@nixpkgs.nixlore.dev>
In-Reply-To: <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev> <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#discussion_r833500967
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
> @@ -1,28 +1,40 @@
> [...]
> +
>      src = fetchFromGitHub {
>        owner = "pineappleEA";
>        repo = "pineapple-src";
>        rev = "EA-${version}";
> -      sha256 = "013xxgyn8y5fv0xbrm0zfl9xmi0gx4hpflrbjskg1hcvb2bjqyvj";
> +      sha256 = "sha256-TTfjJBqbIRsHa8draDpqSvozGbgA5/SPSSHV7IESLEg=";
> +      fetchSubmodules = true;

For whatever reason `nix-prefetch-git` generates a wrong checksum when not using `fetchSubmodules`/`--fetch-submodules`. It doesn't actually have any submodules, this is just done for the update script.
