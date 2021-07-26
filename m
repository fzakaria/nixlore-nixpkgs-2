From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt-dllist: 1.0.0 -> 1.0.1
Date: Mon, 26 Jul 2021 07:57:40 +0000
Message-ID: <131372.rc676376420@nixpkgs.nixlore.dev>
In-Reply-To: <131372.patch.71ed647de558@nixpkgs.nixlore.dev>
References: <131372@nixpkgs.nixlore.dev> <131372.patch.71ed647de558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131372#discussion_r676376420
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt-dllist/default.nix b/pkgs/development/ocaml-modules/lwt-dllist/default.nix
> @@ -2,21 +2,20 @@
> [...]
>    };
>  
> -  propagatedBuildInputs = [
> +  checkInputs = [
>      lwt
>    ];
> -
>    doCheck = true;

```suggestion
  doCheck = lib.versionAtLeast ocaml.version "4.03";
```
