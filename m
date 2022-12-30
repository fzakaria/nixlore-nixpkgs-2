From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] androidenv: fix missing packages in repo json
Date: Fri, 30 Dec 2022 21:02:12 +0000
Message-ID: <208137.rc1059518929@nixpkgs.nixlore.dev>
In-Reply-To: <208137.patch.8767d9e03f70@nixpkgs.nixlore.dev>
References: <208137@nixpkgs.nixlore.dev> <208137.patch.8767d9e03f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208137#discussion_r1059518929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -6,12 +6,15 @@
>      url = "https://github.com/NixOS/nixpkgs/archive/20.09.tar.gz";
>      sha256 = "1wg61h4gndm3vcprdcg7rc4s1v3jkm5xd7lw8r2f67w502y94gcy";
>    }),
> -  pkgs ? import nixpkgsSource {},
> -  pkgsi686Linux ? import nixpkgsSource { system = "i686-linux"; },*/
> +  pkgs ? import nixpkgsSource {
> +      config.allowUnfree = true;

we are using 2 spaces to intend nix code
