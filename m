From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Tue, 02 Nov 2021 09:59:23 +0000
Message-ID: <142850.rc740895897@nixpkgs.nixlore.dev>
In-Reply-To: <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r740895897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      sha256 = "1xdkvjfw550lpjw5fsrv7mbnx5i8ix8lrxcd31yipm8p9g4vjcdn";
> +    };
> +  };
> +in
> +stdenv.mkDerivation {
> +  pname = "scala-cli";
> +  inherit version;
> +  buildInputs = [ coreutils autoPatchelfHook installShellFiles zlib stdenv.cc.cc ];

```suggestion
  nativeBuildInputs = [ autoPatchelfHook installShellFiles ];

  buildInputs = [ coreutils zlib stdenv.cc.cc ];
```
