From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dyff: init at 1.4.3
Date: Thu, 19 Aug 2021 09:27:01 +0000
Message-ID: <134772.rc691943408@nixpkgs.nixlore.dev>
In-Reply-To: <134772.patch.a2027edd2033@nixpkgs.nixlore.dev>
References: <134772@nixpkgs.nixlore.dev> <134772.patch.a2027edd2033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134772#discussion_r691943408
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dyff/default.nix b/pkgs/development/tools/dyff/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, buildGoModule, fetchFromGitHub}:
> +
> +let
> +  version = "1.4.3";
> +in
> +
> +buildGoModule rec {
> +  inherit version;

You can directly use `version = "1.4.3"` here, and remove the `let ... in` as `rec` mean (in `buildGoModule rec`) that child can directly access property of this attrset (so `rev = "v${version}"` will work)
