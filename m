From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocprofiler: init at 5.3.3
Date: Sun, 27 Nov 2022 21:14:49 +0000
Message-ID: <203226.rc1033010577@nixpkgs.nixlore.dev>
In-Reply-To: <203226.patch.3ab335bc97ef@nixpkgs.nixlore.dev>
References: <203226@nixpkgs.nixlore.dev> <203226.patch.3ab335bc97ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203226#discussion_r1033010577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocprofiler/default.nix b/pkgs/development/libraries/rocprofiler/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "-DCMAKE_C_COMPILER=hipcc"
> +    "-DCMAKE_CXX_COMPILER=hipcc"
> +    "-DPROF_API_HEADER_PATH=${roctracer.src}/inc/ext"
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs test/run.sh
> +    patchShebangs bin/*.sh

```suggestion
    patchShebangs test/run.sh bin/*.sh
```
