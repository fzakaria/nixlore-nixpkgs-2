From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: revamp
Date: Fri, 24 Jul 2020 17:58:59 +0000
Message-ID: <93715.rc460205832@nixpkgs.nixlore.dev>
In-Reply-To: <93715.rc460202717@nixpkgs.nixlore.dev>
References: <93715@nixpkgs.nixlore.dev> <93715.rc460202717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93715#discussion_r460205832
X-GitHub-Login: lovesegfault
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

Probably not, but because I'm overriding the whole phase I thought I'd keep them.
