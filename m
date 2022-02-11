From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Fri, 11 Feb 2022 00:03:40 +0000
Message-ID: <159057.rc804253606@nixpkgs.nixlore.dev>
In-Reply-To: <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804253606
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -1,31 +1,113 @@
> [...]
> +        --replace 'GIT_TIMESTAMP = 0' 'GIT_TIMESTAMP = ${timestamp}' \
> +        --replace 'GIT_COMMIT = unknown' 'GIT_COMMIT = "${commit}"'
> +    cat qflipper_common.pri
> +
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

```suggestion
    runHook preInstall
    
    mkdir -p $out/bin
  
```
(Whitespace makes more sense when the code below from my other comment is visible)
