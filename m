From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: init at 1.0.0
Date: Tue, 04 Aug 2020 04:01:06 +0000
Message-ID: <94625.rc464785199@nixpkgs.nixlore.dev>
In-Reply-To: <94625.patch.616962ffd9de@nixpkgs.nixlore.dev>
References: <94625@nixpkgs.nixlore.dev> <94625.patch.616962ffd9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94625#discussion_r464785199
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bpytop/default.nix b/pkgs/tools/system/bpytop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  buildInputs = [ python3Packages.python makeWrapper ];
> +  propagatedBuildInputs = [ python3Packages.psutil ];
> +
> +  installPhase = ''
> +    sed -i -e "s#/usr/\[local/\]#$out/#g" \

Should this happen in `fixupPhase`?
