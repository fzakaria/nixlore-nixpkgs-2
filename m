From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 16:06:29 +0000
Message-ID: <258301.rc1342891231@nixpkgs.nixlore.dev>
In-Reply-To: <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1342891231
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  # dosbox-x really wants to use its own SDL_NET
> +  # https://github.com/joncampbell123/dosbox-x/blob/5eea489cda7c1e6fbd1ded6932dd8459b5e0693a/build-sdl2#L42
> +  preConfigure = ''
> +    ./autogen.sh
> +    pushd vs/sdlnet
> +    ./build-dosbox.sh
> +    popd
> +  '';

1. Instead of calling the custom autogen script, we can let automatic hooks take care of it by putting `autoreconfHook` into `nativeBuildInputs`.

2. This way of handling the vendored SDL_net doesn't sit well with me… At the very least it certainly breaks cross-compiling because this doesn't pass through all of the flags needed there.

Would this be maintainable for you? If not, and you're fine with co-maintaining, then you can also add me to maintainers - I'm interested in it for the NEC PC-98 system emulation. :slightly_smiling_face:
```suggestion
  # dosbox-x uses a modified SDL_net
  # https://github.com/joncampbell123/dosbox-x/blob/5eea489cda7c1e6fbd1ded6932dd8459b5e0693a/build-sdl2#L42
  preConfigure = let 
    custom-SDL_net = (SDL_net.override { SDL = SDL2; }).overrideAttrs (oa: {
      pname = "${finalAttrs.pname}-vendored-${oa.pname}";
      inherit (finalAttrs) version src;
      sourceRoot = "${finalAttrs.src.name}/vs/sdlnet";
      nativeBuildInputs = oa.nativeBuildInputs ++ [
        autoconf
        automake
      ];  
      preConfigure = ''
        ./autogen.sh
      '';
      configureFlags = oa.configureFlags ++ (with lib.strings; [
        (enableFeature true "static")
        (enableFeature false "shared")
      ]); 
    });
  in ''
    ln -s ${custom-SDL_net} vs/sdlnet/linux-host
  '';
```
