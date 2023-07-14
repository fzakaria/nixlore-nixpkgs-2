From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 18:09:57 +0000
Message-ID: <243459.rc1264010817@nixpkgs.nixlore.dev>
In-Reply-To: <243459@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264010817
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +      starlette = prev.starlette.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.20.4";
> +        src = fetchPypi {
> +          inherit (oldAttrs) pname;
> +          inherit version;
> +          hash = "sha256-QvzzEi+Zj+/OPixa1+Xtvw8Cz2hdZGqDoI1ARyavUIQ=";
> +        };
> +        buildInputs = with python3.pkgs; [

`with python3.pkgs;` within the overlay should be `with final;`
