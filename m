From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.64.1 -> 1.0.0
Date: Fri, 27 Jan 2023 03:28:45 +0000
Message-ID: <211864.rc1088556055@nixpkgs.nixlore.dev>
In-Reply-To: <211864.patch.022c01aa39f1@nixpkgs.nixlore.dev>
References: <211864@nixpkgs.nixlore.dev> <211864.patch.022c01aa39f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211864#discussion_r1088556055
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -61,17 +63,31 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  # require a typical building environment (including C compiler and stuff).
> -  # Just for the sake of documentation, the next lines are maintained here.
> -  doCheck = false;
>    nativeCheckInputs = [ ninja pkg-config ];
> +  checkInputs = [ zlib ];
>    checkPhase = ''
> -    python ./run_project_tests.py
> +    patchShebangs "test cases"

Mucho whitespace
