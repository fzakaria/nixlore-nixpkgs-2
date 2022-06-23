From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 13:04:09 +0000
Message-ID: <178397.rc904997016@nixpkgs.nixlore.dev>
In-Reply-To: <178397.patch.c8fba8254a5f@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.patch.c8fba8254a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904997016
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/generic.nix b/pkgs/development/libraries/science/math/tensorrt/generic.nix
> @@ -0,0 +1,65 @@
> [...]
> +    install -D --target-directory="$out/bin" targets/x86_64-linux-gnu/bin/trtexec
> +  '';
> +
> +  # Make sure the shared-object files within this package can find each other at
> +  # runtime.
> +  postFixup = ''
> +    echo 'Patching RPATH of libnvinfer libs'
> +    patchelf --debug --add-rpath '$ORIGIN' \

This seems to execute before `autoPatchelfHook`, s.t. autoPatchelf removes `$ORIGIN` for the final rpath.
You can verify that by building `cudaPackages.tensorrt` and checking out `patchelf --print-rpath ./result/lib/libnvinfer*`
The test you suggested before (`assert tensorrt.Builder(tensorrt.Logger())`) fails looking for `libnvinfer.*` things.

It would be nice to have a way to solve this without directly using `patchelf`, but a solution that'll work for now is to modify not the `rpath`, but the list of "needed" dependencies so that `autoPatchelf` knows which paths to keep:

```
  # Inform autoPatchelf to keep $ORIGIN
  postFixup = ''
    echo 'Patching NEEDED of libnvinfer libs'
    patchelf --debug --add-needed 'libnvinfer.so' \
      "$out/lib/libnvinfer.so.${mostOfVersion}" \
      "$out/lib/libnvinfer_plugin.so.${mostOfVersion}" \
      "$out/lib/libnvinfer_builder_resource.so.${mostOfVersion}"
  '';
```
