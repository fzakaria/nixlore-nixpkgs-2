From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headsetcontrol: init at 2.6
Date: Sun, 26 Dec 2021 20:31:02 +0000
Message-ID: <152003.rc775282203@nixpkgs.nixlore.dev>
In-Reply-To: <152003.patch.cfe5cf106c49@nixpkgs.nixlore.dev>
References: <152003@nixpkgs.nixlore.dev> <152003.patch.cfe5cf106c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152003#discussion_r775282203
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/headsetcontrol/default.nix b/pkgs/tools/audio/headsetcontrol/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp build/headsetcontrol $out/bin
> +
> +    ${
> +      if stdenv.isLinux then ''
> +        mkdir -p $out/lib/udev/rules.d
> +        cp build/70-headsets.rules $out/lib/udev/rules.d
> +    '' else ""
> +    }

```suggestion
    ${lib.optionalString stdenv.isLinux ''
      mkdir -p $out/lib/udev/rules.d
      cp build/70-headsets.rules $out/lib/udev/rules.d
    ''}
```
(Note: this may not be relevant, if we can drop the phase override)
