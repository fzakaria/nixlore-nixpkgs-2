From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Promote allowUnfreePredicate in remediation message
Date: Sun, 07 Jun 2020 22:43:16 +0000
Message-ID: <89564.rc436408893@nixpkgs.nixlore.dev>
In-Reply-To: <89564.patch.f6650152bdf3@nixpkgs.nixlore.dev>
References: <89564@nixpkgs.nixlore.dev> <89564.patch.f6650152bdf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89564#discussion_r436408893
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -80,14 +80,44 @@ let
> [...]
> +  remediate_unfree = attrs:
> +    ''
> +      a) For `nixos-rebuild` you can allow unfree packages globally:
> +        { nixpkgs.config.allowUnfree = true; }
> +
> +      Or configure a predicate to whitelist specific packages:
> +        { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
> +            "package-name-to-whitelist"

we could actually include the package name here, i think. `attrs.name`
