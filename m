From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Wed, 06 Jul 2022 08:27:16 +0000
Message-ID: <179963.rc914562644@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc913297918@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc913297918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r914562644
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

Create an attrset where the name is Nixpkgs-compatible platform name, and the value is name of the directory in `./bin`. With a simple `optionalString` delete other directories or don't copy them altogether depending on the value of `stdenv` platform. You can probably reuse an attrset where you declare all available tarballs.
