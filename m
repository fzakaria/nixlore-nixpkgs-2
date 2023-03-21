From: "vaci" <vaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeron: init at 1.40.0
Date: Tue, 21 Mar 2023 10:44:47 +0000
Message-ID: <191663.rc1143188334@nixpkgs.nixlore.dev>
In-Reply-To: <191663.rc1142806254@nixpkgs.nixlore.dev>
References: <191663@nixpkgs.nixlore.dev> <191663.rc1142806254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191663#discussion_r1143188334
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/aeron/default.nix b/pkgs/servers/aeron/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D --mode=0444 --target-directory="$out/share/java" \

The default mode is 0755, at least according to install --help:

`  -m, --mode=MODE     set permission mode (as in chmod), instead of rwxr-xr-x`

Existing practice seems to be to set the mode on jar files to 0444:

```
nix-env -iA nixpkgs.javaPackages.jogl_2_3_2
ls -al ~/.nix-profile/share/java/jogl-all.jar
-r--r--r-- 2 root root 3401119 Jan  1  1970 /home/vaci/.nix-profile/share/java/jogl-all.jar
```

Would installed jars typically include the version in the jar filename, or not?
