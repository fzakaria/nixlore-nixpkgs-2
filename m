From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Mon, 17 Jul 2023 14:18:09 +0000
Message-ID: <240333.rc1265438620@nixpkgs.nixlore.dev>
In-Reply-To: <240333.rc1263064716@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev> <240333.rc1263064716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#discussion_r1265438620
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -1,203 +1,119 @@
> [...]
> -      # remove executable bit from headers
> -      chmod -x "$path"
> -    done
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./configure
> +    runHook postConfigure
>    '';

I was able to get rid of the custom configure phase by making sure no args get passed to the configure script:

96e6dcafd14e0c26fa51b166914040e27269a7e0
