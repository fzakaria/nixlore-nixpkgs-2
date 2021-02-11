From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 1.9.6.1196 -> 1.9.8.1344
Date: Thu, 11 Feb 2021 00:51:06 +0000
Message-ID: <112517.rc574188637@nixpkgs.nixlore.dev>
In-Reply-To: <112517.patch.cfbab142df73@nixpkgs.nixlore.dev>
References: <112517@nixpkgs.nixlore.dev> <112517.patch.cfbab142df73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112517#discussion_r574188637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/squeezelite/default.nix b/pkgs/applications/audio/squeezelite/default.nix
> @@ -47,23 +57,30 @@ in stdenv.mkDerivation {
> [...]
> +    ++ optional sslSupport "-DUSE_SSL";
> 
>    installPhase = ''
>      runHook preInstall
> 
> -    install -Dm755 -t $out/bin                   squeezelite
> -    install -Dm644 -t $out/share/doc/squeezelite *.txt *.md
> +    install -Dm555 -t $out/bin                   ${name}

I would revert that or change it to pname because otherwise the binary could be installed with a version number.
