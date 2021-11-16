From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polylith: 0.1.0-alpha9 -> 0.2.12-alpha
Date: Tue, 16 Nov 2021 18:02:42 +0000
Message-ID: <139463.rc750533359@nixpkgs.nixlore.dev>
In-Reply-To: <139463.patch.ebe6d6a4780f@nixpkgs.nixlore.dev>
References: <139463@nixpkgs.nixlore.dev> <139463.patch.ebe6d6a4780f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139463#discussion_r750533359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/polylith/default.nix b/pkgs/development/tools/misc/polylith/default.nix
> @@ -34,11 +40,22 @@ stdenv.mkDerivation rec {
>    installCheckPhase = ''
>      runHook preInstallCheck
>  
> -    $out/bin/poly help | fgrep -q '${version}'
> +    $out/bin/poly help | fgrep -q '${lib.removePrefix "v" version}'

```suggestion
    $out/bin/poly help | fgrep -q '${version}'
```
