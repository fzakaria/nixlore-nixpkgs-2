From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 08:02:22 +0000
Message-ID: <182218.rc928094262@nixpkgs.nixlore.dev>
In-Reply-To: <182218.r1048514105@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.r1048514105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928094262
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-deco-01-v2-driver/default.nix b/pkgs/misc/drivers/xp-pen-deco-01-v2-driver/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{opt,bin}
> +    cp -r App/usr/lib/pentablet/{pentablet,resource.rcc,conf} $out/opt
> +    chmod +x $out/opt/pentablet
> +    cp -r App/lib $out/lib
> +    sed -i 's#usr/lib/pentablet#${dataDir}#g' $out/opt/pentablet
> +    makeWrapper $out/opt/pentablet $out/bin/xp-pen-deco-01-v2-driver \

I don't think the version should be apart of the executables name, that might break configurations in the future. In my opinion we should try to match upstreams executable names to avoid confusion.

Also, you could include the wrapper arguments from `wrapQtAppsHook` in this to avoid double wrapping the executable:
```suggestion
    makeWrapper $out/opt/pentablet $out/bin/pentablet \
      "${qtWrapperArgs[@]}"
```
You should also set `dontWrapQtApps = true;` with that.

I do think it would be best to move the `makeWrapper` functionality to `postFixup` though, as to ensure all setup hooks are properly propagated.
