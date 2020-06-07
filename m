From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Set datadir so that the path to the DriConf defaults is correct
Date: Sun, 07 Jun 2020 18:05:40 +0000
Message-ID: <89657.c640256941@nixpkgs.nixlore.dev>
In-Reply-To: <89657@nixpkgs.nixlore.dev>
References: <89657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89657#issuecomment-640256941
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat so should I move the whole `share/` directory (still tiny) from `$drivers` to `$out`?:
```console
$ du -sh /nix/store/br6c6zm6n8h48qyrb9a4qvf3nyqkcvr6-mesa-20.0.2-drivers/share/
64K     /nix/store/br6c6zm6n8h48qyrb9a4qvf3nyqkcvr6-mesa-20.0.2-drivers/share/
$ tree /nix/store/br6c6zm6n8h48qyrb9a4qvf3nyqkcvr6-mesa-20.0.2-drivers/share/
/nix/store/br6c6zm6n8h48qyrb9a4qvf3nyqkcvr6-mesa-20.0.2-drivers/share/
├── drirc.d
│   └── 00-mesa-defaults.conf
├── glvnd
│   └── egl_vendor.d
│       └── 50_mesa.json
└── vulkan
    └── icd.d
        ├── intel_icd.x86_64.json
        └── radeon_icd.x86_64.json

5 directories, 4 files
```

In that case I think it would not end up in `/run/opengl-driver/` anymore. But we could obviously change this by modifying `nixos/modules/hardware/opengl.nix`.

If we only load `drirc.d/00-mesa-defaults.conf` from the Nix store we don't need it in `/run/opengl-driver/` anyway, but I don't know if we have other mechanisms that depend on `/run/opengl-driver/share/` and I'm not familiar with the other files.
