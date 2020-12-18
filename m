From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: init at 5.4.4
Date: Fri, 18 Dec 2020 09:28:04 +0000
Message-ID: <96046.rc545706311@nixpkgs.nixlore.dev>
In-Reply-To: <96046.patch.ce5d0b66b3d0@nixpkgs.nixlore.dev>
References: <96046@nixpkgs.nixlore.dev> <96046.patch.ce5d0b66b3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96046#discussion_r545706311
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keystore-explorer/default.nix b/pkgs/applications/misc/keystore-explorer/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ jre ];
> +
> +  installPhase = ''
> +    substituteInPlace ./kse.sh --replace "java -jar" "${jre}/bin/java -jar"
> +    mkdir -p $out/bin
> +    cp -R ./* $out/
> +    rm $out/kse.exe
> +    mv $out/kse.sh $out/keystore-explorer.sh

Why?
