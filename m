From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polylith: 0.1.0-alpha9 -> 0.2.12-alpha
Date: Tue, 16 Nov 2021 18:02:34 +0000
Message-ID: <139463.rc750533265@nixpkgs.nixlore.dev>
In-Reply-To: <139463.patch.ebe6d6a4780f@nixpkgs.nixlore.dev>
References: <139463@nixpkgs.nixlore.dev> <139463.patch.ebe6d6a4780f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139463#discussion_r750533265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/polylith/default.nix b/pkgs/development/tools/misc/polylith/default.nix
> @@ -1,12 +1,18 @@
> [...]
>    pname = "polylith";
> -  version = "0.1.0-alpha9";
> +  version = "v0.2.12-alpha";
>  
>    src = fetchurl {
> -    url = "https://github.com/polyfy/polylith/releases/download/v${version}/poly-${version}.jar";
> -    sha256 = "0mjn0fibj7z8wihk5frhyd5ai2bmzm909701sphjs7j9lgg0gc4k";
> +    url = "https://github.com/polyfy/polylith/releases/download/${version}/poly-${lib.removePrefix "v" version}.jar";

```suggestion
    url = "https://github.com/polyfy/polylith/releases/download/v${version}/poly-$version}.jar";
```
