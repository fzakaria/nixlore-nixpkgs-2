From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Sun, 27 Mar 2022 12:38:05 +0000
Message-ID: <165472.rc835901392@nixpkgs.nixlore.dev>
In-Reply-To: <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev> <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#discussion_r835901392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -0,0 +1,156 @@
> [...]
> +  postConfigure = ''
> +    cp ${compat-list} ./dist/compatibility_list/compatibility_list.json
> +  '';
> +
> +  # Fix vulkan detection
> +  postFixup = ''
> +    wrapProgram $out/bin/yuzu --prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib
> +    wrapProgram $out/bin/yuzu-cmd --prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib

```suggestion
    for bin in $out/bin/yuzu $out/bin/yuzu-cmd; do
      wrapProgram $file --prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib
   done
```
just an idea
