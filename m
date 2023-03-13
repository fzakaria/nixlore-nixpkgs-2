From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: init at 1.0.27
Date: Mon, 13 Mar 2023 13:40:06 +0000
Message-ID: <220724.rc1133960646@nixpkgs.nixlore.dev>
In-Reply-To: <220724.patch.f9337c309545@nixpkgs.nixlore.dev>
References: <220724@nixpkgs.nixlore.dev> <220724.patch.f9337c309545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220724#discussion_r1133960646
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wasm-tools/default.nix b/pkgs/tools/misc/wasm-tools/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoLock.lockFile = ./Cargo.lock;
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  cargoHash = "sha256-6UXHBDbObv2HsC99WfhwOaesUF8diLH8Kqgn4dkD2cc=";
> +
> +  cargoBuildFlags = [ "--package wasm-tools" ];

```suggestion
  cargoBuildFlags = [ "--package" "wasm-tools" ];
```
