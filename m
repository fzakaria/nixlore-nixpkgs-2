From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catatonit: init at 0.1.5, fix podman --init
Date: Tue, 02 Mar 2021 10:27:01 +0000
Message-ID: <114821.rc585444332@nixpkgs.nixlore.dev>
In-Reply-To: <114821.rc585437666@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev> <114821.rc585437666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821#discussion_r585444332
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/catatonit/default.nix b/pkgs/applications/virtualization/catatonit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/openSUSE/catatonit/commit/75014b1c3099245b7d0f44f24d7f6dc4888a45fd.patch";
> +      sha256 = "sha256-9VMNUT1U90ocjvE7EXYfLxuodDwTXXHYg89qqa5Jq0g=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = lib.optionals (!stdenv.hostPlatform.isMusl) [ glibc glibc.static ];

Without `glibc.static` the executable would be linked to `/nix/store/.../libc.so.6` dynamically (checked it). We want a fully static binary so it can work inside any container.
