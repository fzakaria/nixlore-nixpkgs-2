From: "8-bit-fox" <8-bit-fox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Thu, 01 Jun 2023 11:52:14 +0000
Message-ID: <234428.rc1213035163@nixpkgs.nixlore.dev>
In-Reply-To: <234428.rc1212912273@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.rc1212912273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1213035163
X-GitHub-Login: 8-bit-fox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/please-cli/default.nix b/pkgs/applications/misc/please-cli/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp $src/please.sh $out/bin/
> +    wrapProgram $out/bin/please.sh \
> +      --prefix PATH : ${lib.makeBinPath [ curl jq ]}
> +    ln -s $out/bin/please.sh $out/bin/please

Good point, thank you!
