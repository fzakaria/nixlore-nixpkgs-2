From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: wrap in separate derivation, fixes #97250
Date: Tue, 08 Sep 2020 00:36:49 +0000
Message-ID: <97388.rc484594576@nixpkgs.nixlore.dev>
In-Reply-To: <97388.patch.289ca470cb52@nixpkgs.nixlore.dev>
References: <97388@nixpkgs.nixlore.dev> <97388.patch.289ca470cb52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97388#discussion_r484594576
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -8,144 +8,168 @@
> [...]
> -  postFixup = optionalString cudaSupport ''
> -    for program in $out/bin/blender $out/bin/.blender-wrapped; do
> -      isELF "$program" || continue
> -      addOpenGLRunpath "$program"
> -    done
> +  } # --python-expr is used to workaround https://developer.blender.org/T74304
> +  ''
> +    makeWrapper "${unwrapped}/${blenderExecutable}" "$out/${blenderExecutable}" \

```suggestion
    makeWrapper "$unwrapped/${blenderExecutable}" "$out/${blenderExecutable}" \
```
This should allow to override the unwrapped blender.
