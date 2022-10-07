From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry2nix: 1.31.0 -> 1.33.0
Date: Fri, 07 Oct 2022 22:51:34 +0000
Message-ID: <194865.rc990539764@nixpkgs.nixlore.dev>
In-Reply-To: <194865.patch.aa463a0d1dcc@nixpkgs.nixlore.dev>
References: <194865@nixpkgs.nixlore.dev> <194865.patch.aa463a0d1dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194865#discussion_r990539764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
> @@ -1351,30 +1416,52 @@ lib.composeManyExtensions [
> [...]
> +            if lib.versionOlder super.poetry-core.version "1.1"
> +            then "poetry/__init__.py"
> +            else "./src/poetry/core/__init__.py";
> +        in
> +        {
> +          # "Vendor" dependencies (for build-system support)
> +          postPatch = ''
> +            find .

```suggestion
```
That command just lists all files which spams the build log.
