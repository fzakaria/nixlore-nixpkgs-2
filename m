From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penelope: init at 0.9.2
Date: Thu, 26 Oct 2023 23:07:10 +0000
Message-ID: <240422.rc1373909266@nixpkgs.nixlore.dev>
In-Reply-To: <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
References: <240422@nixpkgs.nixlore.dev> <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240422#discussion_r1373909266
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/penelope/default.nix b/pkgs/development/python-modules/penelope/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  name = "penelope";
> +  owner = "brightio";
> +  version = "0.9.2";
> +  repo = name;
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    inherit owner repo;

These values don't propagate as expected when using a override, due to the use of `rec`. They way does not indicate a false affordance. 

```suggestion
    owner = "brightio";
    repo = "penelope";
```
