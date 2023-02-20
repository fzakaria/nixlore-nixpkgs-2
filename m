From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 20 Feb 2023 13:47:36 +0000
Message-ID: <216245.rc1111981866@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1111981866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/linux-enable-ir-emitter/default.nix b/pkgs/applications/system/linux-enable-ir-emitter/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm 644 sources/*.py -t $out/lib/linux-enable-ir-emitter/ -v
> +    install -Dm 644 sources/command/*.py -t $out/lib/linux-enable-ir-emitter/command/ -v
> +    install -Dm 755 sources/driver/driver-generator -t $out/lib/linux-enable-ir-emitter/driver/ -v
> +    install -Dm 755 sources/driver/execute-driver -t $out/lib/linux-enable-ir-emitter/driver/ -v

Please drop the -v to not spam the logs
