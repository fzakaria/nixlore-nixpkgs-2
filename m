From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Thu, 24 Nov 2022 11:48:04 +0000
Message-ID: <201937.rc1031420773@nixpkgs.nixlore.dev>
In-Reply-To: <201937.patch.2ff4e9ea8463@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev> <201937.patch.2ff4e9ea8463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#discussion_r1031420773
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
> @@ -1,12 +1,15 @@
> [...]
>  in
>    nodePackages.package.override {
>      preRebuild = ''
>        export ESBUILD_BINARY_PATH="${pkgs.esbuild_netlify}/bin/esbuild"
>      '';
> -    src = fetchFromGitHub (lib.importJSON ./netlify-cli.json);
> +    src = fetchFromGitHub {
> +      inherit (meta) owner repo rev sha256;

```suggestion
      inherit (sourceInfo) owner repo rev sha256;
```
