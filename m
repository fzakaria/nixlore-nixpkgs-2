From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-viewer: init at 2.26
Date: Wed, 15 Mar 2023 14:11:52 +0000
Message-ID: <221178.rc1137145302@nixpkgs.nixlore.dev>
In-Reply-To: <221178.patch.ca226cafce20@nixpkgs.nixlore.dev>
References: <221178@nixpkgs.nixlore.dev> <221178.patch.ca226cafce20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221178#discussion_r1137145302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpu-viewer/default.nix b/pkgs/applications/misc/gpu-viewer/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  postFixup = ''
> +    rm $out/bin/gpu-viewer
> +    makeWrapper ${python3.interpreter} $out/bin/gpu-viewer \
> +      --chdir "$out/share/gpu-viewer/Files" \
> +      --prefix PATH : "${lib.makeBinPath [ clinfo glxinfo lsb-release vdpauinfo vulkan-tools ]}" \
> +      --add-flags "$out/share/gpu-viewer/Files/GPUViewer.py" \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \

```suggestion
```
please wrap the python script with wrapPythonPrograms. I think it needs to be moved to $out/bin for that
