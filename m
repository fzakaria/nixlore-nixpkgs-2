From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Thu, 12 Jan 2023 14:58:27 +0000
Message-ID: <208964.rc1068227873@nixpkgs.nixlore.dev>
In-Reply-To: <208964.patch.e2e55f8075c2@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev> <208964.patch.e2e55f8075c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#discussion_r1068227873
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ESBUILD_BINARY_PATH = "${lib.getExe esbuild'}";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/kaufkauflist $out/share/pocketbase
> +    cp -vr build/* $out/share/kaufkauflist/
> +    cp -v pb_schema.json $out/share/pocketbase/

I asked this earlier (don't think you responded to it), but does it make sense to have the database schema served alongside the site itself? I guess it really doesn't matter, but thought I'd ask.
