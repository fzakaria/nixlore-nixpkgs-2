From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add libpulseaudio to LD_LIBRARY_PATH
Date: Mon, 19 Dec 2022 18:05:49 +0000
Message-ID: <205790.rc1052490104@nixpkgs.nixlore.dev>
In-Reply-To: <205790.patch.7c05d9eaa30c@nixpkgs.nixlore.dev>
References: <205790@nixpkgs.nixlore.dev> <205790.patch.7c05d9eaa30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205790#discussion_r1052490104
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -66,6 +67,7 @@ stdenv.mkDerivation rec {
>      popd
>  
>      makeWrapper '${electron}/bin/electron' "$out/bin/teams-for-linux" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio ]} \

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio pipewire ]} \
```
