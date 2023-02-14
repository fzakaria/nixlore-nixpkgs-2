From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Tue, 14 Feb 2023 14:51:28 +0000
Message-ID: <216142.rc1105928658@nixpkgs.nixlore.dev>
In-Reply-To: <216142.patch.93e9aac7dc26@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev> <216142.patch.93e9aac7dc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#discussion_r1105928658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -7,13 +7,34 @@ let
> [...]
> +
> +    find toolchains -type d -name bin -or -name lib64 | while read dir; do
> +        autoPatchelf "$dir"
> +    done
> +
> +    # Patch executables
> +    if [ -d prebuilt/linux-x86_64 ]; then
> +        autoPatchelf prebuilt/linux-x86_64

```suggestion
      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/renderscript/prebuilt/linux-x86_64/lib64
    fi

    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64 ]; then
      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64
    fi

    find toolchains -type d -name bin -or -name lib64 | while read dir; do
      autoPatchelf "$dir"
    done

    # Patch executables
    if [ -d prebuilt/linux-x86_64 ]; then
      autoPatchelf prebuilt/linux-x86_64
```
