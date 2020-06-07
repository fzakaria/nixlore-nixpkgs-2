From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sun, 07 Jun 2020 04:49:03 +0000
Message-ID: <89408.rc436324452@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc436293651@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc436293651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r436324452
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "libucl";
> +  version = "0.8.1";
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ] ++
> +  stdenv.lib.concatLists (
> +    stdenv.lib.mapAttrsToList (
> +      name: value:
> +      stdenv.lib.optionals value (featureDeps."${name}" or [])

This won't work, as `featureDeps` doesn't map 1-1 with `feature` attrSet. I added the `or` in order to provide a default value when `feat` is not found in `featureDeps`.
