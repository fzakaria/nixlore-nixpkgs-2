From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Wed, 05 May 2021 07:32:04 +0000
Message-ID: <121706.rc626326578@nixpkgs.nixlore.dev>
In-Reply-To: <121706.rc626123190@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev> <121706.rc626123190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#discussion_r626326578
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
> @@ -0,0 +1,45 @@
> +{ fetchFromGitHub, buildGoModule, lib, stdenv }:
> +
> +buildGoModule rec {
> +  pname = "kratos";
> +  version = "v0.6.0-alpha.1.pre.2";

I think this leads to the following error in tests:
```
version: 0.6.0-alpha.1.pre.2
         ^-- does not match pattern "^v(0|[1-9]\\d*)\\.(0|[1-9]\\d*)\\.(0|[1-9]\\d*)(?:-((?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(?:\\.(?:0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*))?(?:\\+([0-9a-zA-Z-]+(?:\\.[0-9a-zA-Z-]+)*))?$"

--- FAIL: TestViperProvider (0.02s)
```
It happened after I have overridden the postBuild hook with `make test`.
But most of the tests fail anyway for many different reasons, so... Fixed.
