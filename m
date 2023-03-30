From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt-retrieval-plugin: init at unstable-2023-03-28
Date: Thu, 30 Mar 2023 20:28:03 +0000
Message-ID: <223955.rc1153755000@nixpkgs.nixlore.dev>
In-Reply-To: <223955.patch.d01dbc1d6331@nixpkgs.nixlore.dev>
References: <223955@nixpkgs.nixlore.dev> <223955.patch.d01dbc1d6331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223955#discussion_r1153755000
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiktoken/default.nix b/pkgs/development/python-modules/tiktoken/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cp ${./Cargo.lock} Cargo.lock
> +  '';
> +in
> +buildPythonPackage {
> +  inherit pname version src postPatch;
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.6";

tiktoken requires Python >= 3.8.
See [pyproject.toml](https://github.com/openai/tiktoken/blob/e1c661edf3604706bb2db59cfc7bf92f73c09761/pyproject.toml#L10).
