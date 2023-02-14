From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Tue, 14 Feb 2023 15:11:50 +0000
Message-ID: <216142.rc1105956808@nixpkgs.nixlore.dev>
In-Reply-To: <216142.rc1105928047@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev> <216142.rc1105928047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#discussion_r1105956808
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -7,13 +7,34 @@ let
> [...]
>    autoPatchelfIgnoreMissingDeps = true;
>    buildInputs = lib.optionals (os == "linux") [ pkgs.zlib ];
> -  patchInstructions = ''
> +
> +  patchElfBnaries = ''
> +    # Patch the executables of the toolchains, but not the libraries -- they are needed for crosscompiling
> +    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/renderscript/prebuilt/linux-x86_64/lib64 ]; then
> +        addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/renderscript/prebuilt/linux-x86_64/lib64

I didn't create that code. I just moved it around. But I'll fix that.
