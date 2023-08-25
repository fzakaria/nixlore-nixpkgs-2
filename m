From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Fri, 25 Aug 2023 12:21:04 +0000
Message-ID: <245844.rc1305591172@nixpkgs.nixlore.dev>
In-Reply-To: <245844.rc1304456435@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev> <245844.rc1304456435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1305591172
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexbinhex/default.nix b/pkgs/tools/misc/hexbinhex/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sed -i s/gcc/${stdenv.cc.targetPrefix}gcc/g Makefile
> +    sed -i s/-m64//g Makefile
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp ./bin2hex $out/bin

I have taken another route. I added `substituteInPlace Makefile --replace '/usr/local' $out` and moved the line `mkdir -p $out/bin` to preBuild, therefore we can now omit the custom `installPhase`.
