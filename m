From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 1.7 -> 1.8
Date: Sat, 24 Jul 2021 09:36:10 +0000
Message-ID: <130884.rc675976131@nixpkgs.nixlore.dev>
In-Reply-To: <130884.patch.ac98755c6124@nixpkgs.nixlore.dev>
References: <130884@nixpkgs.nixlore.dev> <130884.patch.ac98755c6124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130884#discussion_r675976131
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/sof-firmware/default.nix b/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
> @@ -3,18 +3,19 @@
> [...]
>  
>    dontFixup = true; # binaries must not be stripped or patchelfed
>  
>    installPhase = ''
> +    cd v${version}.x
>      mkdir -p $out/lib/firmware/intel/
>      cp -a sof-v${version} $out/lib/firmware/intel/sof
>      cp -a sof-tplg-v${version} $out/lib/firmware/intel/sof-tplg

After further consideration I don't think it makes sense to use the upstream install script. However, I think it is worthwhile to address the review comments left by the bot:
```suggestion
    runHook preInstall
    cd v${version}.x
    mkdir -p $out/lib/firmware/intel/
    cp -a sof-v${version} $out/lib/firmware/intel/sof
    cp -a sof-tplg-v${version} $out/lib/firmware/intel/sof-tplg
    runHook postInstall
```
