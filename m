From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Fri, 15 Oct 2021 03:24:18 +0000
Message-ID: <139354.c943955577@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-943955577
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes btw, that doesn't actually look exactly right, unless its a copy/paste error. The `10_nvidia.json` file should be in an `egl_vendor.d` dir.

```

/run/opengl-driver/share
❯ tree                         
.
├── egl
│   └── egl_external_platform.d
│       └── 10_nvidia_wayland.json
├── glvnd
│   └── egl_vendor.d
│       └── 10_nvidia.json
└── vulkan
    ├── icd.d
    │   └── nvidia_icd.json
    └── implicit_layer.d
        └── nvidia_layers.json
```

But it probably doesn't affect you since our libglvnd is patched to look in the /run/ path first, where the 10_nvidia.json is already in the right place.
