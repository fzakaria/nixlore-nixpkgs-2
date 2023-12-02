From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sat, 02 Dec 2023 05:07:51 +0000
Message-ID: <255185.rc1412724727@nixpkgs.nixlore.dev>
In-Reply-To: <255185.r1760780097@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.r1760780097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1412724727
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,202 @@
> [...]
> +    done
> +
> +    # Install libraries
> +    mkdir -p $out/lib
> +    mv libjlinkarm.so* $out/lib
> +    # This library is opened via dlopen at runtime
> +    for libr in $out/lib/*; do
> +      ln -s $libr $out/bin

I do realise you might have just copied this from the dropped package, but do you happen to know the reason why the shared libraries are moved into `$out/bin`? It seems counterintuitive, as you shouldn't be able to run it as a binary.
