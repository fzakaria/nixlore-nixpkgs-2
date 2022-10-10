From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Mon, 10 Oct 2022 07:50:59 +0000
Message-ID: <194578.rc990998474@nixpkgs.nixlore.dev>
In-Reply-To: <194578.patch.9f7914afa2cd@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev> <194578.patch.9f7914afa2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#discussion_r990998474
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -46,19 +51,20 @@ let
> [...]
> +    sha256 = "sha256-+4H1BjEgxqkAEvRyr2Tg3wXutnMvlYQEdT5jz644fMA=";
>      fetchSubmodules = true;
>    };
>  
>    patches = [
>      # Lets obs-browser build against CEF 90.1.0+
>      ./Enable-file-access-and-universal-access-for-file-URL.patch
> +    ./Provide-runtime-plugin-destination-as-relative-path.patch

Does it make more sense to set the variable we're patching in the wrapper (like we set some runtime dependencies in the preFixup phase)? 🤔 

Edit: just to clarify this should be sufficient enough (if I understood the patch right 🤔 ):
```patch
  preFixup = ''
    qtWrapperArgs+=(
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ xorg.libX11 libvlc ]}"
+     --set OBS_PLUGIN_DESTINATION: "$out/plugins"
      ''${gappsWrapperArgs[@]}
    )
'';
```
