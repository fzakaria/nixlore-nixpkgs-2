From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrodigal: init
Date: Sat, 15 Jul 2023 09:53:46 +0000
Message-ID: <243541.rc1264370567@nixpkgs.nixlore.dev>
In-Reply-To: <243541.patch.bb81d55a813b@nixpkgs.nixlore.dev>
References: <243541@nixpkgs.nixlore.dev> <243541.patch.bb81d55a813b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243541#discussion_r1264370567
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrodigal/default.nix b/pkgs/development/python-modules/pyrodigal/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [ archspec ];
> +
> +  buildInputs = [ cython ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pyrodigal" ];

Would you mind adding the following, which punches a hole in the sandbox on Darwin that is needed in order to run the import check (at least on my aarch64-darwin machine):
```
sandboxProfile = ''
  # Used by archspec to detect the CPU when importing pyrodigal.
  (allow process-exec (literal "/usr/sbin/sysctl"))
'';
```
