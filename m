From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-node-shell: init at 1.6.0
Date: Fri, 15 Jul 2022 13:14:29 +0000
Message-ID: <180670.rc922153993@nixpkgs.nixlore.dev>
In-Reply-To: <180670.patch.8ee452b03a00@nixpkgs.nixlore.dev>
References: <180670@nixpkgs.nixlore.dev> <180670.patch.8ee452b03a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180670#discussion_r922153993
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix b/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "kvaps";
> +    repo = "kubectl-node-shell";
> +    rev = "v${version}";
> +    sha256 = "sha256-dAsNgvHgquXdb2HhLDYLk9IALneKkOxQxKb7BD90+1E=";
> +  };
> +

```suggestion
  strictDeps = true;
  buildInputs = [ bash ];
```

strictDeps is on by default when cross-compiling it is also good to set it in the native case

bash has to be added to buildInputs so that patchShebangs patches the shebang in the script
