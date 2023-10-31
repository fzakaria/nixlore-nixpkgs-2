From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 13:20:03 +0000
Message-ID: <256230.rc1377575430@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.7d667a0996d7@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.7d667a0996d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377575430
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      "/dev/video*"
> +      "/dev/dri"
> +    ];
> +    cuda.onFeatures = [ "cuda" ];
> +    cuda.paths = opengl.paths ++ [
> +      "/dev/nvidia*"
> +    ];
> +  }

@SomeoneSerge these seem like the defaults from the module definition. Is there a way to avoid having a copy here which could get out of sync? Perhaps by moving the defaults to their own nix expression and referencing them that way instead?
