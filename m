From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Sat, 08 Jan 2022 17:26:53 +0000
Message-ID: <153896.rc780688446@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.56b407d573f3@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.56b407d573f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780688446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
> @@ -0,0 +1,36 @@
> [...]
> +    echo '#!/usr/bin/env bash ' >> $out/bin/blender-${name}
> +    for p in $program_PATH; do
> +      echo "export PATH=\$PATH:$p " >> $out/bin/blender-${name}
> +    done
> +    for p in $program_PYTHONPATH; do
> +      echo "export PYTHONPATH=\$PYTHONPATH:$p " >> $out/bin/blender-${name}
> +    done
> +    echo '${blender}/bin/blender "$@"' >> $out/bin/blender-${name}

```suggestion
    echo 'exec ${blender}/bin/blender "$@"' >> $out/bin/blender-${name}
```
