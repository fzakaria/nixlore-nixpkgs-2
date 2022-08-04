From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 08:48:01 +0000
Message-ID: <183099.rc937519530@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937155178@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937155178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937519530
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  nativeBuildInputs = [ fakeCargo setuptools-scm ];
> +  propagatedBuildInputs = [ appdirs milksnake pyyaml ];
> +
> +  checkInputs = [ hypothesis jinja2 mock pytestCheckHook ];
> +
> +  preBuild = ''
> +    mkdir -p rust/target/release/deps
> +    ln -s ${native}/lib/libcmsis_cffi.* rust/target/release/deps/

It just produces one file, though I replaced it with `${stdenv.hostPlatform.extensions.sharedLibrary}`
