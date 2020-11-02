From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Mon, 02 Nov 2020 18:51:59 +0000
Message-ID: <102512.rc516186793@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r516186793
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/blackmagic-desktop-video/default.nix b/pkgs/tools/video/blackmagic-desktop-video/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp $sourceRoot/usr/lib/*.so $out/lib
> +    cp $sourceRoot/usr/lib/blackmagic/DesktopVideo/libgcc_s.so.1 $out/lib/
> +    cp $sourceRoot/usr/lib/blackmagic/DesktopVideo/DesktopVideoHelper $out/bin/
> +  '';
> +
> +  fixupPhase = ''
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +    --set-rpath "$out/lib:${lib.makeLibraryPath [ libcxx libcxxabi ]}" \

Please indent the parameters to patchelf by one level / two spaces.
