From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylevel: init at 1.0.0
Date: Sat, 23 Jul 2022 19:10:44 +0000
Message-ID: <182428.rc928155622@nixpkgs.nixlore.dev>
In-Reply-To: <182428.patch.a9ec42c41bcf@nixpkgs.nixlore.dev>
References: <182428@nixpkgs.nixlore.dev> <182428.patch.a9ec42c41bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182428#discussion_r928155622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/waylevel/default.nix b/pkgs/tools/misc/waylevel/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  cargoHash = "sha256-gw5m1/btJ5zZP04C7BCnHqEOUBoeu0whK8W7xA+xSQo=";
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +  wrapProgram $out/bin/waylevel \
> +  --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"

```suggestion
    wrapProgram $out/bin/waylevel \
    --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
```
can't we use patchelf here or patch the dlopen call?
