From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.markup: 0.8.2 -> 1.0.0, ocamlPackages.lambdasoup: 0.7.1 -> 0.7.2
Date: Sun, 06 Dec 2020 17:53:34 +0000
Message-ID: <106078.rc537090158@nixpkgs.nixlore.dev>
In-Reply-To: <106078.patch.c3453aab5dae@nixpkgs.nixlore.dev>
References: <106078@nixpkgs.nixlore.dev> <106078.patch.c3453aab5dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106078#discussion_r537090158
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lambdasoup/default.nix b/pkgs/development/ocaml-modules/lambdasoup/default.nix
> @@ -1,18 +1,23 @@
> [...]
>      rev = version;
> -    sha256 = "14lndpsnzjjg58sdwxqpsv7kz77mnwn5658lya9jyaclj8azmaks";
> +    sha256 = "0php51lyz3ll0psazjd59yw02xb9w84150gkyiwmn3fa0iq8nf7m";
>    };
>  
>    propagatedBuildInputs = [ markup ];
>  
> +  doCheck = true;

```suggestion
  doCheck = lib.versionAtLeast ocaml.version "4.04";
```
