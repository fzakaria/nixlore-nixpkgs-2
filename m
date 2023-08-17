From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: init at 16.20.4
Date: Thu, 17 Aug 2023 12:06:57 +0000
Message-ID: <247912.rc1297125551@nixpkgs.nixlore.dev>
In-Reply-To: <247912.rc1297078626@nixpkgs.nixlore.dev>
References: <247912@nixpkgs.nixlore.dev> <247912.rc1297078626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247912#discussion_r1297125551
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/schemacrawler/default.nix b/pkgs/development/tools/schemacrawler/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r {config,lib} $out/
> +
> +    makeWrapper ${jre}/bin/java $out/bin/schemacrawler \
> +      --add-flags "-cp $out/lib/*:$out/config" \
> +      --add-flags schemacrawler.Main
> +  '';

Thanks, fixed!
