From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-mpi: init at 2021.8.0
Date: Mon, 22 May 2023 23:26:34 +0000
Message-ID: <223471.rc1201292962@nixpkgs.nixlore.dev>
In-Reply-To: <223471.patch.dff586795569@nixpkgs.nixlore.dev>
References: <223471@nixpkgs.nixlore.dev> <223471.patch.dff586795569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223471#discussion_r1201292962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-mpi/test.nix b/pkgs/development/libraries/intel-mpi/test.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "intel-mpi-test";
> +  version = intel-mpi.version;
> +
> +  nativeBuildInputs = [ rpmextract pkg-config ];
> +  buildInputs = [ intel-mpi ];
> +  dontUnpack = true;
> +
> +  env.test_exts = toString ["c" "cpp"];

```suggestion
  env.test_exts = "c cpp";
```
