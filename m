From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-plot: init at 1.1.12
Date: Wed, 02 Nov 2022 22:43:37 +0000
Message-ID: <198923.rc1012357948@nixpkgs.nixlore.dev>
In-Reply-To: <198923.rc1010338188@nixpkgs.nixlore.dev>
References: <198923@nixpkgs.nixlore.dev> <198923.rc1010338188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198923#discussion_r1012357948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/json-plot/default.nix b/pkgs/applications/graphics/json-plot/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  fetchFromGitHub,
> +  buildGoPackage,
> +}: let
> +  repo = "jp";
> +  version = "1.1.12";
> +  owner = "sgreben";
> +in
> +  buildGoPackage {

> my understanding was that we should aim to mimic upstream dependency resolution as closely as possible to prevent "breaks on nix" issues?

Yes and no. For go we do that but for example for python and most other things we ignore those if the package still works for practical reasons. But since upstream is pretty much dead we can use goPackagePath here.
