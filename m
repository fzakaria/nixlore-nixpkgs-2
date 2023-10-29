From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: unstable-2021-04-29 -> unstable-2023-04-13
Date: Sun, 29 Oct 2023 18:08:17 +0000
Message-ID: <249554.rc1375487539@nixpkgs.nixlore.dev>
In-Reply-To: <249554.patch.6a9e12d552a5@nixpkgs.nixlore.dev>
References: <249554@nixpkgs.nixlore.dev> <249554.patch.6a9e12d552a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249554#discussion_r1375487539
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
> @@ -1,45 +1,62 @@
> [...]
>      cp gpu_burn $out/bin/
>      cp compare.ptx $out/share/
> -  '';
>  
> -  postFixup = ''
> -    addOpenGLRunpath $out/bin/gpu_burn
> +    runHook postInstall
>    '';

```suggestion

  passthru.updateScript = unstableGitUpdater {
    url = "https://github.com/wilicc/gpu-burn.git";
  };

```
