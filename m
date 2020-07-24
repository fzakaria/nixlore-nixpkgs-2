From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: revamp
Date: Fri, 24 Jul 2020 17:52:35 +0000
Message-ID: <93715.rc460202717@nixpkgs.nixlore.dev>
In-Reply-To: <93715.patch.2aa39298b6d2@nixpkgs.nixlore.dev>
References: <93715@nixpkgs.nixlore.dev> <93715.patch.2aa39298b6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93715#discussion_r460202717
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -1,65 +1,68 @@
> [...]
> -    mv * $out/opt
> -    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RoonServer
> -    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RoonAppliance
> -    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RAATServer
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
>  
> +  installPhase = ''
> +    runHook preInstall

I'd bet the `runHook`s aren't actually required for proper operation... are they?
