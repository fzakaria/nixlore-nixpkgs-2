From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-grpc: init at 1.1.0
Date: Mon, 26 Apr 2021 06:46:37 +0000
Message-ID: <120553.rc620013817@nixpkgs.nixlore.dev>
In-Reply-To: <120553.rc619902432@nixpkgs.nixlore.dev>
References: <120553@nixpkgs.nixlore.dev> <120553.rc619902432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120553#discussion_r620013817
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-go-grpc/default.nix b/pkgs/development/tools/protoc-gen-go-grpc/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoPackage
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildGoPackage rec {

As mentioned in the PR description and the commit message, 

> Using `buildGoModule` did not work for this package, and produced the error "main module (google.golang.org/grpc) does not contain package google.golang.org/grpc/cmd/protoc-gen-go-grpc". Since `buildGoModule` and `buildGoPackage` both seem in common use and both have their advantages (#84826) just using `buildGoPackage` seems like a reasonable solution here.

Do you disagree? Why?
