From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Tue, 06 Apr 2021 20:20:52 +0000
Message-ID: <118685.rc608153774@nixpkgs.nixlore.dev>
In-Reply-To: <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r608153774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -0,0 +1,74 @@
> +{ lib, fetchFromGitHub, fetchzip, rustPlatform, cmake, openssl, perl, pkg-config }:
> +
> +let
> +  fetchNpmPackage = {name, version, sha256, js_prod_file, js_dev_file, ...} @ args:
> +  let
> +    package = fetchzip {
> +      url = "https://registry.npmjs.org/${name}/-/${baseNameOf name}-${version}.tgz";
> +      sha256 = sha256;

```suggestion
      inherit sha256;
```
