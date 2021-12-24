From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Fri, 24 Dec 2021 18:31:08 +0000
Message-ID: <148550.rc775065415@nixpkgs.nixlore.dev>
In-Reply-To: <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r775065415
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -136,24 +129,28 @@ stdenv.mkDerivation rec {
> [...]
>      maintainers = with maintainers; [ goibhniu veprbl ];
>    };
> +};
> +in
> +symlinkJoin {
> +  name = "blender-${blender-unwrapped.version}";
> +
> +  paths = [ blender-unwrapped ];

```
runCommandNoCC {
# ...

  unwrapped = blender-unwrapped;
  buildCommand = ''
    wrapProgram $unwrapped/foo/bar/blender
  '';
}
```
Allows to do things like
```nix
blender.overrideAttrs (_: { unwrapped = blender.unwrapped.overrideAttrs (_: { /* src = ...; */ }); })
```
As well as simply accessing the unwrapped derivation

See prior PR #97388
