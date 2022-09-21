From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2ray: 4.45.0 -> 5.1.0 and refactor
Date: Wed, 21 Sep 2022 07:26:31 +0000
Message-ID: <192196.rc976139053@nixpkgs.nixlore.dev>
In-Reply-To: <192196.rc976110148@nixpkgs.nixlore.dev>
References: <192196@nixpkgs.nixlore.dev> <192196.rc976110148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192196#discussion_r976139053
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/default.nix b/pkgs/tools/networking/v2ray/default.nix
> @@ -1,69 +1,63 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
>  
> -    installPhase = ''
> -      install -Dm755 v2ray v2ctl -t $out/bin
> -    '';
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 "$NIX_BUILD_TOP"/go/bin/main $out/bin/v2ray

Oops, I just incorrectly read `buildGoPackage`'s code to find this. Fixed now.
