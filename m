From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substitute-all.nix: Define in terms of the `substitute` bash function
Date: Wed, 11 Oct 2023 17:02:55 +0000
Message-ID: <238636.rc1355388704@nixpkgs.nixlore.dev>
In-Reply-To: <238636.rc1291688978@nixpkgs.nixlore.dev>
References: <238636@nixpkgs.nixlore.dev> <238636.rc1291688978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238636#discussion_r1355388704
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
> @@ -1,12 +1,52 @@
> [...]
> +, passthru ? { }
> +, meta ? { }
> +# The remaining arguments are the variables to replace.
> +, ...
> +}@args:
> +
> +let
> +  variables = builtins.removeAttrs args [

My 2c: I think we could have a new interface but at the same time having a better `substituteAll` that does what it is supposed to do would be much better.
