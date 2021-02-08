From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Mon, 08 Feb 2021 23:56:47 +0000
Message-ID: <89084.rc572461240@nixpkgs.nixlore.dev>
In-Reply-To: <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r572461240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  patchPhase = ''
> +    cd plugins/LinuxVST
> +    rm build/CMakeCache.txt
> +    mkdir -p include/vstsdk
> +    cp -r ${airwindows-ports}/include/vstsdk/CMakeLists.txt include/vstsdk/
> +    cp -r ${vst-sdk}/pluginterfaces include/vstsdk/pluginterfaces
> +    cp -r ${vst-sdk}/public.sdk/source/vst2.x/* include/vstsdk/
> +    chmod -R 777 include/vstsdk/pluginterfaces

```suggestion
    chmod -R 755 include/vstsdk/pluginterfaces
```
