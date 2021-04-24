From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgp: 1.9 -> 1.10
Date: Sat, 24 Apr 2021 07:41:58 +0000
Message-ID: <120244.rc619605572@nixpkgs.nixlore.dev>
In-Reply-To: <120244.patch.2819d5ea231b@nixpkgs.nixlore.dev>
References: <120244@nixpkgs.nixlore.dev> <120244.patch.2819d5ea231b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120244#discussion_r619605572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -59,6 +60,12 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/opt/rgp $out/bin
>      cp -r . $out/opt/rgp/
>  
> +    for script in $out/opt/rgp/scripts/*; do
> +      substituteInPlace $script \
> +        --replace "/bin/bash" "${bash}/bin/bash"

Is this a shebang? If yes we should use patchShebang.
