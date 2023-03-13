From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uring: init at 0.5
Date: Mon, 13 Mar 2023 20:40:42 +0000
Message-ID: <220865.rc1134591223@nixpkgs.nixlore.dev>
In-Reply-To: <220865.patch.9452cde79eaf@nixpkgs.nixlore.dev>
References: <220865@nixpkgs.nixlore.dev> <220865.patch.9452cde79eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220865#discussion_r1134591223
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    repo = "ocaml-${pname}";
> +    rev = "v${param.version}";
> +    sha256 = param.sha256;
> +  };
> +
> +  propagatedBuildInputs = [
> +    cstruct
> +    dune-configurator

dune-configurator need not be propagated (please move it to `buildInputs`).
