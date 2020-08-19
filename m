From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: new at 1.2.0
Date: Wed, 19 Aug 2020 00:34:26 +0000
Message-ID: <95662.rc472567719@nixpkgs.nixlore.dev>
In-Reply-To: <95662.patch.b59e7c06c88d@nixpkgs.nixlore.dev>
References: <95662@nixpkgs.nixlore.dev> <95662.patch.b59e7c06c88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95662#discussion_r472567719
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/oci-seccomp-bpf-hook/default.nix b/pkgs/applications/virtualization/oci-seccomp-bpf-hook/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  postBuild = ''
> +    sed -i "s;HOOK_BIN_DIR;$out/bin;g" oci-seccomp-bpf-hook.json

Could use `substituteInPlace` here.
