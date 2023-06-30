From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Fri, 30 Jun 2023 23:19:32 +0000
Message-ID: <240808.rc1248335243@nixpkgs.nixlore.dev>
In-Reply-To: <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1248335243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, name ? "fetchpijul"
> +}:
> +if change != null && state != null then
> +  throw "Only one of change or state can be set"
> +else
> +  stdenvNoCC.mkDerivation {
> +    inherit name;
> +    builder = ./builder.sh;

We don't necessarily need to use builder and shouldn't probably add new usages.
