From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rvvm: init at 0.5-20230125.4de27d7
Date: Sat, 28 Jan 2023 00:07:01 +0000
Message-ID: <212710.rc1089557971@nixpkgs.nixlore.dev>
In-Reply-To: <212710.patch.b67ea20d4ca3@nixpkgs.nixlore.dev>
References: <212710@nixpkgs.nixlore.dev> <212710.patch.b67ea20d4ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212710#discussion_r1089557971
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rvvm/default.nix b/pkgs/applications/virtualization/rvvm/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/lib $out/include/devices
> +    cp out/rvvm $out/bin
> +    cp out/librvvm.{so,a} $out/lib
> +    cp src/rvvmlib.h $out/include
> +    cp src/devices/*.h $out/include/devices
> +  '';

(Upstream should really add an install target to the Makefile)
And when you override a particular phase, don't forget to run the pre and post hooks. The use of `install` is preferable as it makes sure the permissions are correct and is cleaner to read.
```suggestion
  installPhase = ''
    runHook preInstall

    install -d    $out/{bin,lib,include/devices}
    install -m755 out/rvvm           -t $out/bin
    install -m755 out/librvvm.{a,so} -t $out/lib
    install -m644 src/rvvmlib.h      -t $out/include
    install -m644 src/devices/*.h    -t $out/include/devices

    runHook postInstall
  '';
```
