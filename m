From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 26 Aug 2022 09:38:01 +0000
Message-ID: <188002.rc955861594@nixpkgs.nixlore.dev>
In-Reply-To: <188002.patch.f3e20dbfb08a@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.patch.f3e20dbfb08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r955861594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -67,19 +67,14 @@ in
> [...]
> -    }; in
> -      pkgs.runCommand "ngx_brotli-src" { } ''
> -        cp -a ${gitsrc} $out
> -        substituteInPlace $out/filter/config \
> -          --replace '$ngx_addon_dir/deps/brotli/c' ${lib.getDev pkgs.brotli}
> -      '';
> -    inputs = [ pkgs.brotli ];
> +      fetchSubmodules = true;

```suggestion
```
we want to use our brotli if possible to not rely on commits like https://github.com/google/ngx_brotli/commit/6e975bcb015f62e1f303054897783355e2a877dc
