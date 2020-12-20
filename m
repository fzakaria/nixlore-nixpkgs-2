From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: init at 5.4.4
Date: Sun, 20 Dec 2020 02:09:34 +0000
Message-ID: <96046.rc546308919@nixpkgs.nixlore.dev>
In-Reply-To: <96046.rc545718209@nixpkgs.nixlore.dev>
References: <96046@nixpkgs.nixlore.dev> <96046.rc545718209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96046#discussion_r546308919
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keystore-explorer/default.nix b/pkgs/applications/misc/keystore-explorer/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    substituteInPlace ./kse.sh --replace "java -jar" "${jre}/bin/java -jar"
> +    mkdir -p $out/bin
> +    cp -R ./* $out/
> +    rm $out/kse.exe
> +    mv $out/kse.sh $out/keystore-explorer.sh
> +    ln -s $out/keystore-explorer.sh $out/bin/keystore-explorer

Ended up having to directly write the script similarly to jd-gui: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/jd-gui/default.nix#L90
