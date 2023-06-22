From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.domain-local-await:_0.2.0_?= =?utf-8?q?=E2=86=92_0.2.1;_ocamlPackages.thread-table:_init_at_0.1.0?=
Date: Thu, 22 Jun 2023 14:02:02 +0000
Message-ID: <238937.rc1238579546@nixpkgs.nixlore.dev>
In-Reply-To: <238937.patch.44ff8583ff17@nixpkgs.nixlore.dev>
References: <238937@nixpkgs.nixlore.dev> <238937.patch.44ff8583ff17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238937#discussion_r1238579546
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/thread-table/default.nix b/pkgs/development/ocaml-modules/thread-table/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/ocaml-multicore/${pname}/releases/download/${version}/${pname}-${version}.tbz";
> +    sha256 = "d84BwC9W5udWJgYuaQwmA1e2d6uk0v210M7nK72VjXs=";
> +  };
> +
> +  checkInputs = [
> +    mdx
> +  ];

The `alcotest` library is also needed.

Btw, you must set the `doCheck` attribute in order to enable the tests.
