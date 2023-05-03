From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddev: init at 1.21.4
Date: Wed, 03 May 2023 22:10:42 +0000
Message-ID: <210579.rc1184343036@nixpkgs.nixlore.dev>
In-Reply-To: <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev> <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579#discussion_r1184343036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = version;
> +  src = fetchFromGitHub {
> +    owner = "ddev";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Wjg0Yxo/ulY6R6hhUMFvNZUSwpXENmAHU7GPbgdw7tw=";
> +  };
> +  buildInputs = [ bash curl git go ];

Please patch that the build requires a git clone. We can replace the values returned by git with dummy values or version.

```
build flags: SHELL=/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash build
fatal: not a git repository (or any of the parent directories): .git
make: *** [Makefile:96: .gotmp/bin/darwin_arm64/mkcert] Error 6
``` 

Also please split the packages for cross compilation into nativeBuildInputs and buildInputs.
