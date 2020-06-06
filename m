From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sat, 06 Jun 2020 19:18:05 +0000
Message-ID: <89408.rc436293651@nixpkgs.nixlore.dev>
In-Reply-To: <89408.patch.a739d310c1dc@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.patch.a739d310c1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r436293651
X-GitHub-Login: doronbehar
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

If you use `or`, then `lib.optionals` is an overkill. Plus, perhaps it'll be nicer to rename that function's arguments:

```suggestion
      feat: enable:
      if enable then featureDeps."${feat}" else []
```
