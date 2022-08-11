From: "alternateved" <alternateved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: patch out Exec's absolute path in .desktop file
Date: Thu, 11 Aug 2022 18:00:07 +0000
Message-ID: <186130.rc943769038@nixpkgs.nixlore.dev>
In-Reply-To: <186130.patch.3c9ea10eafad@nixpkgs.nixlore.dev>
References: <186130@nixpkgs.nixlore.dev> <186130.patch.3c9ea10eafad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186130#discussion_r943769038
X-GitHub-Login: alternateved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
> @@ -106,6 +106,8 @@ stdenv.mkDerivation rec {
>      makeWrapper $out/opt/tidal-hifi/tidal-hifi $out/bin/tidal-hifi \
>        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
>        "''${gappsWrapperArgs[@]}"
> +    substituteInPlace $out/share/applications/tidal-hifi.desktop --replace \
> +      "/opt/tidal-hifi/tidal-hifi" "${pname}"

I don't think using `${pname}` here adds anything. Might as well use `tidal-hifi` as the name won't change.
