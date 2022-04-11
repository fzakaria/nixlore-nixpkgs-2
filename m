From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: init at 1.6.0
Date: Mon, 11 Apr 2022 01:16:42 +0000
Message-ID: <167221.rc846883383@nixpkgs.nixlore.dev>
In-Reply-To: <167221.rc845759860@nixpkgs.nixlore.dev>
References: <167221@nixpkgs.nixlore.dev> <167221.rc845759860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167221#discussion_r846883383
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -0,0 +1,195 @@
> [...]
> +py.pkgs.pythonPackages.buildPythonApplication rec {
> +  pname = "paperless-ngx";
> +  version = "1.6.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/paperless-ngx/paperless-ngx/releases/download/ngx-${version}/${pname}-${version}.tar.xz";
> +    sha256 = "07mrxbwahkm00n9nvssd6d13p80w333g84cd38bzp0l34nzim5zl";
> +  };

They're not equivalent; this is using the pre-compiled upload to the release, which includes the bundled JS, rather than doing it fully from source.

This is mostly because I can't be bothered to figure out their JS build stack, and it's what the current `paperless-ng` build is doing.
