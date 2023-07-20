From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Thu, 20 Jul 2023 19:49:36 +0000
Message-ID: <243459.rc1269898977@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.fd18043cc185@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.fd18043cc185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1269898977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      starlette = prev.starlette.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.20.4";
> +        src = fetchPypi {
> +          inherit (oldAttrs) pname;
> +          inherit version;
> +          hash = "sha256-QvzzEi+Zj+/OPixa1+Xtvw8Cz2hdZGqDoI1ARyavUIQ=";
> +        };
> +        buildInputs = with final; [

```suggestion
        nativeBuildInputs = with final; [
```
