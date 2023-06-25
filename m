From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: init at unstable-2023-04-06
Date: Sun, 25 Jun 2023 11:56:51 +0000
Message-ID: <225058.rc1241148816@nixpkgs.nixlore.dev>
In-Reply-To: <225058.patch.365667008db0@nixpkgs.nixlore.dev>
References: <225058@nixpkgs.nixlore.dev> <225058.patch.365667008db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225058#discussion_r1241148816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/llama-cpp/default.nix b/pkgs/tools/misc/llama-cpp/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cp ./bin/quantize $out/bin/llama-cpp-quantize
> +
> +    cp ../*.py $out/libexec/
> +
> +    for f in $out/libexec/*.py; do
> +      makeWrapper ${pythonEnv}/bin/python "$out/bin/$(basename $f .py)" \
> +        --add-flags "$f"
> +    done

We can't use one of the python wrappers here?
