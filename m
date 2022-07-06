From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Wed, 06 Jul 2022 10:18:53 +0000
Message-ID: <179963.rc914671453@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc913297918@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc913297918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r914671453
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/common.nix b/pkgs/development/tools/java/jprofiler/common.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +    cp -r . $out
> +
> +    rm -f $out/bin/updater || true
> +    rm -rf $out/bin/updater.app || true
> +    rm -rf $out/bin/linux-ppc* || true
> +    rm -rf $out/bin/linux-armhf || true
> +    rm -rf $out/bin/linux_musl* || true

@azahi that makes things very complicated and adds headache for updating. From another hand the real reason to remove it is fixing build on linux which tries to relink musl's compiled libraries and fails.

=> I'd love to remove all this "removing some parts" at all.
