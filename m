From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 12:45:09 +0000
Message-ID: <242681.rc1263694853@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1259298105@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1259298105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263694853
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      repo = "gi-crystal";
> +      rev = "refs/tags/v0.16.0";
> +      name = "gi-crystal";
> +      hash = "sha256-ij4U8BoSNHpkh5SmvoH5anGB/ZdvmC5zDwJCusR/s/c=";
> +    };
> +
> +  # project dependencies
> +  dependencies = [

FWIW, gi-crystal searches for binding files in the project root (including its dependencies) and generates bindings for them based on their gir files. By default it searches for gir files under `/usr/share/gir-1.0/` but you can pass `:` separated paths to the `GI_TYPELIB_PATH` env var. From a quick look, I do not see anything about not following symlinks (File#exists? is used but it follows symlinks)
