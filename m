From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 12 Aug 2024 17:36:53 +0000
Message-ID: <214906.rc1714156495@nixpkgs.nixlore.dev>
In-Reply-To: <214906.patch.921bd99f8de5@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev> <214906.patch.921bd99f8de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#discussion_r1714156495
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -53,13 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  outputs = [ "out" "dev" ] ++ lib.optionals withDocumentation [ "doc" "man" ];
>    separateDebugInfo = true;
>  
>    mesonFlags = [
>      "-Ddocumentation=${lib.boolToString withDocumentation}"
> -    "-Dlibraries=${lib.boolToString withLibraries}"
>      "-Dtests=${lib.boolToString withTests}"
> +    "-Dscanner=false"

Idk do we need a comment that there is a separately maintained `wayland-scanner` derivation now which is why this is not to be configurable, or is this self-evident...
