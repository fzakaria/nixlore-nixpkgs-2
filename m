From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Sun, 08 Jan 2023 17:07:39 +0000
Message-ID: <207770.rc1064174520@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1064174520
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +    # Copy Rom(s) to OTRExporter for asset generation.
> +    ln -s ${ootRom} OTRExporter/oot.z64
> +    ${lib.optionalString enableDualMqRom "ln -s ${ootMqRom} OTRExporter/oot-mq.z64" }
> +  '';
> +
> +  # Extract assets. This does compile a fair bit of code, which is why it is not done in the configure phase.
> +  preBuild = ''
> +    cmake --build . --target ExtractAssets -v ''${cmakeFlagsArray[@]}

```suggestion
    cmake --build . --target ExtractAssets ''${cmakeFlagsArray[@]}
```
