From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: 0.16.4 -> unstable-2021-09-24
Date: Tue, 05 Oct 2021 17:12:21 +0000
Message-ID: <140628.rc722446553@nixpkgs.nixlore.dev>
In-Reply-To: <140628.patch.e1aed21464ca@nixpkgs.nixlore.dev>
References: <140628@nixpkgs.nixlore.dev> <140628.patch.e1aed21464ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140628#discussion_r722446553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -50,11 +64,18 @@ stdenv.mkDerivation rec {
> [...]
> +    rtmidi
>    ];
> 
>    postPatch = ''
>      sed -i 's:"deps/json/single_include/nlohmann/json\.hpp":<nlohmann/json.hpp>:' \
>          src/core/{conf,init,midiMapConf,patch}.cpp
> +    sed -i 's:<RtMidi.h>:<${rtmidi.src}/RtMidi.h>:' \
> +        src/{core/kernelMidi,gui/elems/config/tabMidi,utils/ver}.cpp

Can we use substituteInPlace instead? Also please use / or | as a delimiter for sed.
