From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Sun, 03 Mar 2024 20:08:52 +0000
Message-ID: <250020.rc1510381278@nixpkgs.nixlore.dev>
In-Reply-To: <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1510381278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conan_1/package.nix b/pkgs/by-name/co/conan_1/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +    packageOverrides = self: super: {
> +      # conan v1.xx requires old semver instead of node-semver
> +      semver = super.semver.overridePythonAttrs (old: rec {
> +        version = "0.6.1";
> +        src = fetchPypi {
> +          inherit (old) pname;
> +          inherit version;
> +          sha256 = "4016f7c1071b0493f18db69ea02d3763e98a633606d7c7beca811e53b5ac66b7";

```suggestion
          hash = "4016f7c1071b0493f18db69ea02d3763e98a633606d7c7beca811e53b5ac66b7";
```
