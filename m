From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellij: init at 0.5.1
Date: Thu, 22 Apr 2021 00:19:25 +0000
Message-ID: <120101.rc617977745@nixpkgs.nixlore.dev>
In-Reply-To: <120101.patch.213539373080@nixpkgs.nixlore.dev>
References: <120101@nixpkgs.nixlore.dev> <120101.patch.213539373080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120101#discussion_r617977745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0mhxq0pr87lz36wfn3g9yvgx5k6xwf69yvvjvrm3vf1l6hwm9nf6";
> +  };
> +
> +  buildInputs = [ cargo-make ]
> +    ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration libiconv ];
> +
> +  buildPhase = "cargo make";

```suggestion
```

That will most likely not work and break the build in nix. @danieldk any idea how to build using cargo make?
