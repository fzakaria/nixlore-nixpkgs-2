From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Mon, 17 Jul 2023 19:41:50 +0000
Message-ID: <241537.rc1265821324@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1265751713@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1265751713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1265821324
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [ cython ];
> +
> +  pythonImportsCheck = [ "openTSNE" ];
> +  dontCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script {};
> +    tests.pytest = buildPythonPackage {

That's how I started this package but there was a error about cyclic imports and I only got it working when I moved that part to another derivation removing all but the tests passing the library as dependency for it to find the library.
