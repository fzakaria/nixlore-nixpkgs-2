From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sun, 29 Oct 2023 00:59:28 +0000
Message-ID: <122608.rc1375344105@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1375344105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/popularity-contest-layaring-pipeline.nix b/pkgs/build-support/docker/popularity-contest-layaring-pipeline.nix
> @@ -0,0 +1,34 @@
> [...]
> +    if fromImage != null
> +    then ''
> +      # subtract number of base image layers
> +      baseImageLayersCount=$(tar -xOf "${fromImage}" manifest.json | ${lib.getExe jq} '.[0].Layers | length')
> +
> +      (( usedLayers += baseImageLayersCount ))
> +    ''
> +    else ""

```suggestion
    lib.optionalString (fromImage != null) ''
      # subtract number of base image layers
      baseImageLayersCount=$(tar -xOf "${fromImage}" manifest.json | ${lib.getExe jq} '.[0].Layers | length')

      (( usedLayers += baseImageLayersCount ))
    '';
```
