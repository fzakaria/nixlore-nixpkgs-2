From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libstrangle: use direct nix store path in layer json
Date: Tue, 05 Jul 2022 08:11:08 +0000
Message-ID: <179636.rc913511471@nixpkgs.nixlore.dev>
In-Reply-To: <179636.rc913214523@nixpkgs.nixlore.dev>
References: <179636@nixpkgs.nixlore.dev> <179636.rc913214523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179636#discussion_r913511471
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/libstrangle/default.nix b/pkgs/tools/X11/libstrangle/default.nix
> @@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
>      substituteAllInPlace src/strangle.sh
>      substituteAllInPlace src/stranglevk.sh
>    '';
> +  postInstall = ''
> +    substituteInPlace $out/share/vulkan/implicit_layer.d/libstrangle_vk.json --replace "libstrangle_vk.so" "$out/lib/libstrangle/\$LIB/libstrangle_vk.so"
> +    ln -s lib64 $out/lib/libstrangle/lib # $LIB above expands to lib but should expand to lib32 on 32bit if that ever becomes relevant

That's probably a good idea, forgot we did it this way with mangohud.

We should probably remove the `$LIB` references to remove any confusion.
