From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sun, 01 Jan 2023 01:25:12 +0000
Message-ID: <186810.rc1059694514@nixpkgs.nixlore.dev>
In-Reply-To: <186810.patch.ad778449de00@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.patch.ad778449de00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1059694514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/swagger-cli/default.nix b/pkgs/tools/networking/swagger-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +    src = fullSrc;
> +
> +    npmDepsHash = "sha256-go9eYGCZmbwRArHVTVa6mxL+kjvBcrLxKw2iVv0a5hY=";
> +
> +    buildPhase = ''
> +      npm run bump
> +    '';

```suggestion
{ stdenv
, fetchFromGitHub
, buildNpmPackage
}: 

buildNpmPackage {
  pname = "swagger-cli";
  version = "4.0.4";

  src = fetchFromGitHub {
    owner = "APIDevTools";
    repo = "swagger-cli";
    rev = "v${version}";
    sha256 = "sha256-WgzfSd57vRwa1HrSgNxD0F5ckczBkOaVmrEZ9tMAcRA=";
  };

  npmDepsHash = "sha256-go9eYGCZmbwRArHVTVa6mxL+kjvBcrLxKw2iVv0a5hY=";

  buildPhase = ''
    npm run bump
  '';
```
meta is missing
