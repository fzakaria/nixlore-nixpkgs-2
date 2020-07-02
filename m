From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 05:54:29 +0000
Message-ID: <91342.rc448763672@nixpkgs.nixlore.dev>
In-Reply-To: <91342.rc448724144@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.rc448724144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r448763672
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  sourceRoot = "source/bindings/python";
> +
> +  nativeBuildInputs = [
> +    maturin
> +    pip
> +    python
> +    pythonRecompileBytecodeHook

> I would just remove it.

Ack. Removed it.

> Awkward being both a rust and python package.

From a packaging perspective I fully agree. But I guess it will probably become more common. I have been writing some Python packages with `pyo3` for work as well (where the main code base is Rust) and it's a really nice way of writing Python packages. Near the speed of C, but much simpler to get proper safety.
