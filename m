From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ols: init at nightly-2023-05-18
Date: Wed, 28 Jun 2023 14:09:34 +0000
Message-ID: <240134.rc1245277400@nixpkgs.nixlore.dev>
In-Reply-To: <240134.patch.a83d76a28743@nixpkgs.nixlore.dev>
References: <240134@nixpkgs.nixlore.dev> <240134.patch.a83d76a28743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240134#discussion_r1245277400
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs build.sh
> +  '';
> +
> +  buildPhase = ''
> +    ./build.sh
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild

    ./build.sh

    runHook postBuild
  '';
```
