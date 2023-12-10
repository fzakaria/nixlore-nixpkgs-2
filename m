From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sun, 10 Dec 2023 17:49:13 +0000
Message-ID: <255185.rc1421790737@nixpkgs.nixlore.dev>
In-Reply-To: <255185.rc1412724727@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.rc1412724727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1421790737
X-GitHub-Login: StarGate01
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

The original implementation in the dropped package was written by me as well.

IIRC, the issue was that the JLink executable use dlopen() at runtime to load the library. Somehow, this did not work when the library was placed in the lib/ directory, maybe due to the executable using a relative path, or the lib/ directory not being added to the PATH of the the executable.

I will investigate and report back.
