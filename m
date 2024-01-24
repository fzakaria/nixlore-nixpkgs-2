From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-ocl: update to 2023.1.0, intel-oneapi-compiler: update to 2023.1.0
Date: Wed, 24 Jan 2024 12:18:12 +0000
Message-ID: <245000.rc1464831892@nixpkgs.nixlore.dev>
In-Reply-To: <245000.patch.530ea8242d12@nixpkgs.nixlore.dev>
References: <245000@nixpkgs.nixlore.dev> <245000.patch.530ea8242d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245000#discussion_r1464831892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-oneapi-compiler/default.nix b/pkgs/os-specific/linux/intel-oneapi-compiler/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    ocl-icd
> +  ];
> +
> +  # llvm will provide lib/clang
> +  # ocl-icd will provide lib/libOpenCL.so*
> +  # ignore eclipse plugins
> +  installPhase = ''
> +    install -Dm644 opt/intel/oneapi/compiler/2023.1.0/documentation/en/man/common/man1/dpcpp.1 -t $out/share/man/man1

```suggestion
    installManPage opt/intel/oneapi/compiler/2023.1.0/documentation/en/man/common/man1/dpcpp.1
```

we have a dedicated helper for this. You need to add installShellFiles to nativeBuildInputs to use this.
