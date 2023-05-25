From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Thu, 25 May 2023 16:23:01 +0000
Message-ID: <160802.rc1205755891@nixpkgs.nixlore.dev>
In-Reply-To: <160802.patch.472b1d40db0d@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.patch.472b1d40db0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1205755891
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/user-static.nix b/pkgs/applications/virtualization/qemu/user-static.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "powerpc64-linux"
> +    "powerpc64le-linux"
> +    "riscv32-linux"
> +    "riscv64-linux"
> +    "x86_64-linux"
> +  ];
> +
> +  qemuTargets = map (system: (lib.systems.elaborate { inherit system; }).qemuArch + "-linux-user") qemuUserPlatforms;

```suggestion
  qemuTargets = map (system: (lib.systems.elaborate { inherit system; }).qemuArch + "-user") qemuUserPlatforms;
```

Nothing Linux-specific here, as QEMU also supports user-mode emulation of other (BSD) operating systems.
