From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_3: init at 1.3.0
Date: Wed, 11 May 2022 19:31:17 +0000
Message-ID: <172594.rc870675557@nixpkgs.nixlore.dev>
In-Reply-To: <172594.patch.0041eeba055a@nixpkgs.nixlore.dev>
References: <172594@nixpkgs.nixlore.dev> <172594.patch.0041eeba055a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172594#discussion_r870675557
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8651,6 +8651,11 @@ with pkgs;
>      inherit (linuxPackages) nvidia_x11;
>      nvidiaGpuSupport = config.cudaSupport or false;
>    };
> +  nomad_1_3 = callPackage ../applications/networking/cluster/nomad/1.3.nix {
> +    buildGoModule = buildGo118Module;

```suggestion
    buildGoModule = buildGo117Module;
```

I was surprised by this change, double checking nomad 1.3 is still on go 1.17, see e.g. https://github.com/hashicorp/nomad/blob/v1.3.0/.go-version or CI pipelines. No mention in the changelog either.
