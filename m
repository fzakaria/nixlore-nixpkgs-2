From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysvn: 1.9.12 -> 1.9.18
Date: Mon, 30 May 2022 15:58:49 +0000
Message-ID: <175235.rc884958643@nixpkgs.nixlore.dev>
In-Reply-To: <175235.patch.b1baff69c8e1@nixpkgs.nixlore.dev>
References: <175235@nixpkgs.nixlore.dev> <175235.patch.b1baff69c8e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175235#discussion_r884958643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -19,20 +19,20 @@
> [...]
>  
>    buildInputs = [ bash subversion apr aprutil expat neon openssl ]
>      ++ lib.optionals stdenv.isLinux [ e2fsprogs ]
>      ++ lib.optionals stdenv.isDarwin [ gcc ];
>  
>    postPatch = ''
> -    sed -i "117s|append(|insert(0, |" Tests/benchmark_diff.py
> +    sed -i "118s|append(|insert(0, |" Tests/benchmark_diff.py

This looks a bit brittle to me. Maybe we should switch to a patch to prevent silent breakages.
