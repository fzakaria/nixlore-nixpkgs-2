From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playonlinux: improve wrapping
Date: Wed, 02 Mar 2022 05:15:17 +0000
Message-ID: <162448.rc817354397@nixpkgs.nixlore.dev>
In-Reply-To: <162448.patch.9875d2587349@nixpkgs.nixlore.dev>
References: <162448@nixpkgs.nixlore.dev> <162448.patch.9875d2587349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162448#discussion_r817354397
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
> @@ -127,6 +120,15 @@ in stdenv.mkDerivation {
> [...]
>  
> +  dontWrapGApps = true;
> +  postFixup = ''
> +    makeWrapper $out/share/playonlinux/playonlinux{,-wrapped} \
> +      --prefix PATH : ${binpath} \
> +      ''${gappsWrapperArgs[@]}
> +    makeWrapper ${steam-run}/bin/steam-run $out/bin/playonlinux \
> +      --add-flags $out/share/playonlinux/playonlinux-wrapped \

this doesn't look right
```suggestion
      --add-flags $out/share/playonlinux/playonlinux-wrapped
```
