From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts.{blacklistExtensions, seekTo}: Init at unstable-2022-10-02
Date: Sun, 09 Apr 2023 19:08:15 +0000
Message-ID: <219349.rc1161328566@nixpkgs.nixlore.dev>
In-Reply-To: <219349.rc1161309511@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev> <219349.rc1161309511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349#discussion_r1161328566
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/seek-to.nix b/pkgs/applications/video/mpv/scripts/seek-to.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +let src = fetchFromGitHub {
> +      owner = "occivink"; repo = "mpv-scripts";
> +      rev = "af360f332897dda907644480f785336bc93facf1";
> +      hash = "sha256-KdCrUkJpbxxqmyUHksVVc8KdMn8ivJeUA2eerFZfEE8=";
> +    };
> +    version = "unstable-2022-10-02";
> +in

please move the generic function into it's own file

do something like (don't use name as the argument name since that might be set to something...)

```
{ scriptName
, stdenvNoCC
}:

...mkDerivation rec {
}
```

and then just callPackage ./occivik-generic.nix { scriptName = "bla"; }  it in toplevel if it's really just the scriptName (otherwise create a seperate file if it's more (like extra patches) "{ callPackage }: callPackage ./occivik-generic.nix { scriptName = "...."; other = ... }```)

the unionOfDisjoint in the other file: doing it like this is weird and I'm unsure if it's side-effect free (so do it in toplevel)

or otherwise creating a scope like cinnamon does it https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/cinnamon/default.nix#L3 with all the packages is fine by me. (that's how that usually gets handled)

or feel free to look at existing code in nixpkgs and take inspiration
