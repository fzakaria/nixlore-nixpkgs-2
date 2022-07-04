From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Mon, 04 Jul 2022 23:50:19 +0000
Message-ID: <179963.rc913297918@nixpkgs.nixlore.dev>
In-Reply-To: <179963.r1027931961@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.r1027931961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r913297918
X-GitHub-Login: azahi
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

Why are you deleting these platforms if you are specifying them in your `version.nix` file? You should delete all other platforms sans target one.
