From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Mon, 02 Nov 2020 19:09:06 +0000
Message-ID: <102512.rc516195587@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r516195587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/blackmagic-desktop-video/default.nix b/pkgs/tools/video/blackmagic-desktop-video/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +    --set-rpath "$out/lib:${lib.makeLibraryPath [ libcxx libcxxabi ]}" \
> +    $out/bin/DesktopVideoHelper
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.blackmagicdesign.com/support/family/capture-and-playback";
> +    maintainers = maintainers.hexchen;

```suggestion
    maintainers = with maintainers; [ hexchen ];
```
