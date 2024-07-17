From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Wed, 17 Jul 2024 08:07:41 +0000
Message-ID: <239378.rc1680619739@nixpkgs.nixlore.dev>
In-Reply-To: <239378.rc1680583796@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.rc1680583796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1680619739
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-cloud/package.nix b/pkgs/by-name/ya/yandex-cloud/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  testers,
> +  yandex-cloud,
> +}:
> +let
> +  pname = "yandex-cloud";
> +  sources = lib.importJSON ./sources.json;
> +  inherit (sources) version;
> +  binaries = lib.mapAttrs (_: fetchurl) sources.binaries;

Good point, IIRC binaries were exported via passthru in the first iterations but that is no longer the case. Updated to
```nix
  inherit (sources) version binaries;
  …
  src = fetchurl binaries.${stdenv.hostPlatform.system};
```
