From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: init at 1.0.0
Date: Tue, 04 Aug 2020 14:46:37 +0000
Message-ID: <94625.rc465106773@nixpkgs.nixlore.dev>
In-Reply-To: <94625.rc464785199@nixpkgs.nixlore.dev>
References: <94625@nixpkgs.nixlore.dev> <94625.rc464785199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94625#discussion_r465106773
X-GitHub-Login: herrwiese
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

Fixed that.  I did it in `installPhase` since I overwrite the default phases because of the non-standard install procedure, but yes, this should be the nicer way.
