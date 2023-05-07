From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: Add libstdc++ to the wrapper
Date: Sun, 07 May 2023 08:19:03 +0000
Message-ID: <230234.rc1186805935@nixpkgs.nixlore.dev>
In-Reply-To: <230234.patch.19bb652ec2dc@nixpkgs.nixlore.dev>
References: <230234@nixpkgs.nixlore.dev> <230234.patch.19bb652ec2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230234#discussion_r1186805935
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -56,7 +56,8 @@ stdenv.mkDerivation rec {
>      makeWrapper ${electron}/bin/electron $out/bin/${pname} \
>        --set "LOCAL_GIT_DIRECTORY" ${git} \
>        --add-flags $out/share/${pname}/resources/app \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +      --prefix LD_LIBRARY_PATH : "${stdenv.cc.cc.lib}/lib"

```suggestion
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
```
