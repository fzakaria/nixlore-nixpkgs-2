From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: init at 16.20.4
Date: Sat, 12 Aug 2023 04:50:52 +0000
Message-ID: <247912.rc1292066265@nixpkgs.nixlore.dev>
In-Reply-To: <247912@nixpkgs.nixlore.dev>
References: <247912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247912#discussion_r1292066265
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/schemacrawler-bin/default.nix b/pkgs/development/tools/schemacrawler-bin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -r {config,lib} $out/
> +    cat >$out/bin/schemacrawler <<EOF
> +    #!/bin/sh
> +    ${jre}/bin/java -cp $out/lib/*:$out/config schemacrawler.Main "\$@"
> +    EOF
> +    chmod +x $out/bin/schemacrawler
> +  '';

I think you can use `makeWrapper` here.
