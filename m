From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwig-studio4: add version 4
Date: Thu, 15 Jul 2021 17:35:22 +0000
Message-ID: <130262.rc670676224@nixpkgs.nixlore.dev>
In-Reply-To: <130262.patch.25e3ba2787c0@nixpkgs.nixlore.dev>
References: <130262@nixpkgs.nixlore.dev> <130262.patch.25e3ba2787c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130262#discussion_r670676224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
> @@ -0,0 +1,81 @@
> [...]
> +      -not -name '*.so' \
> +      -not -name '*.jar' \
> +      -not -path '*/resources/*' | \
> +    while IFS= read -r f ; do
> +      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
> +      wrapProgram $f \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix PATH : "${binPath}" \

```suggestion
        --prefix PATH : "${lib.makeBinPath [ xdg-utils ffmpeg ]}" \
```
