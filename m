From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aesmd: allow to customize quote provider library, init sgx-azure-dcap-client at 1.11.2
Date: Sat, 03 Dec 2022 04:41:17 +0000
Message-ID: <203449.rc1038705436@nixpkgs.nixlore.dev>
In-Reply-To: <203449.patch.4e937f0d6b8f@nixpkgs.nixlore.dev>
References: <203449@nixpkgs.nixlore.dev> <203449.patch.4e937f0d6b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203449#discussion_r1038705436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    mkdir src/Linux/ext
> +    ln -s ${headers} src/Linux/ext/intel
> +
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    mkdir src/Linux/ext
    ln -s ${headers} src/Linux/ext/intel
  '';
```
