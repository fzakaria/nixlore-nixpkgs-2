From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Mon, 26 Dec 2022 17:23:08 +0000
Message-ID: <207770.rc1057303145@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1057303145
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +    # Extract assets & generate OTR
> +    ${lib.optionalString enableOotRom "ln -s '${ootRom}' OTRExporter/oot.z64"}
> +    ${lib.optionalString enableOotMqRom "ln -s '${ootMqRom}' OTRExporter/oot-mq.z64"}
> +    cmake --build build-cmake --target ExtractAssets -v
> +
> +    # Make sure it actually made the OTR(s)
> +    ${lib.optionalString enableOotRom "if [ ! -e OTRExporter/oot.z64 ]; then exit 1; fi"}
> +    ${lib.optionalString enableOotMqRom "if [ ! -e OTRExporter/oot-mq.z64 ]; then exit 1; fi"}

If symlinking failed you would get an error earlier, its impossible for this to trigger.
```suggestion
```
