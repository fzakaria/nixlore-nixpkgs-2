From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_5_13.perf: fix build
Date: Mon, 28 Jun 2021 19:17:39 +0000
Message-ID: <128537.rc660052148@nixpkgs.nixlore.dev>
In-Reply-To: <128537.patch.a128e443c4cf@nixpkgs.nixlore.dev>
References: <128537@nixpkgs.nixlore.dev> <128537.patch.a128e443c4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128537#discussion_r660052148
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
> @@ -54,8 +60,10 @@ stdenv.mkDerivation {
>      "-Wno-error=stringop-truncation"
>    ];
>  
> -  postPatch = ''
> +  postPatch = if (kernel.kernelOlder "5.13") then ''
>      patchShebangs scripts/bpf_helpers_doc.py
> +  '' else ''
> +    patchShebangs scripts

Any harm in doing this?

```suggestion
  postPatch = ''
    patchShebangs scripts
  '';
```
