From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opam-publish: init at 2.2.0
Date: Wed, 10 May 2023 20:08:59 +0000
Message-ID: <229665.rc1190348472@nixpkgs.nixlore.dev>
In-Reply-To: <229665.rc1190342050@nixpkgs.nixlore.dev>
References: <229665@nixpkgs.nixlore.dev> <229665.rc1190342050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229665#discussion_r1190348472
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opam-publish/default.nix b/pkgs/development/ocaml-modules/opam-publish/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-FNAWok5tjTOwwpNZ0Xcu9E/R8iXStZqCk/Vqdf9l+zs=";
> +  };
> +
> +  duneVersion = "3";
> +
> +  propagatedBuildInputs = [

So you'd suggest this, then?
```suggestion
  buildInputs = [
```
It looks like things build just fine with that instead of `propagatedBuildInputs`. To be honest, I don't really know why, I just based my packages on other OCaml packages and it looked like a lot of them used `propagatedBuildInputs` so I did that too. You'd say to go for `buildInputs` by default and `propagatedBuildInputs` only if necessary?
