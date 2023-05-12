From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: unstable-2021-09-24 -> 0.24.0
Date: Fri, 12 May 2023 18:24:37 +0000
Message-ID: <231389.rc1192677761@nixpkgs.nixlore.dev>
In-Reply-To: <231389.rc1192325746@nixpkgs.nixlore.dev>
References: <231389@nixpkgs.nixlore.dev> <231389.rc1192325746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231389#discussion_r1192677761
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -58,19 +65,16 @@ stdenv.mkDerivation rec {
> [...]
> -    )
> -    for f in "''${fixup_list[@]}"; do
> -      substituteInPlace "$f" \
> -        --replace "<RtMidi.h>" "<${rtmidi.src}/RtMidi.h>"
> -    done
> -  '';
> +  patches = [
> +    # Included in next release https://github.com/monocasual/giada/pull/635

Wanted to make it clear to remove it on the next update, but added another line along with your suggestion to make it more explicit.
