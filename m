From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 14 Feb 2023 14:17:23 +0000
Message-ID: <216245.rc1105883406@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1105883406
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/linux-enable-ir-emitter/default.nix b/pkgs/applications/system/linux-enable-ir-emitter/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make -C sources/driver
> +
> +    runHook postBuild
> +  '';

```suggestion
  makeFlags = [ "-C" "sources/driver" ];
```
