From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 01:23:49 +0000
Message-ID: <211673.rc1084740181@nixpkgs.nixlore.dev>
In-Reply-To: <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev> <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#discussion_r1084740181
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mox-boot-builder/default.nix b/pkgs/misc/mox-boot-builder/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  filesToInstall = ["wtmi_app.bin"];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p ${installDir}
> +    cp ${lib.concatStringsSep " " filesToInstall} ${installDir}

```suggestion
    mkdir -p $out
    cp wtmi_app.bin $out
```

We don't neeed the level of indirection here. `$out` is the proper way to refer to the (default) output. We don't have enough complexity to warrant concating this way.

> **TIP** in this case `lib.escapeShellArgs` would have been preferred, as it would correctly handle complex cases.
