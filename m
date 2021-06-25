From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jquake: discard debug messages by default
Date: Fri, 25 Jun 2021 03:00:51 +0000
Message-ID: <128030.rc658440432@nixpkgs.nixlore.dev>
In-Reply-To: <128030.rc658198703@nixpkgs.nixlore.dev>
References: <128030@nixpkgs.nixlore.dev> <128030.rc658198703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128030#discussion_r658440432
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jquake/default.nix b/pkgs/applications/misc/jquake/default.nix
> @@ -13,11 +15,14 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
> -    # JQuake emits a lot of debug-like messages in console, but I
> -    # don't think it's in our interest to void them by default. Log them at
> -    # the appropriate level.
> -    sed -i "/^java/ s/$/\ | logger -p user.debug/" JQuake.sh
> +    # Redirect standard output to the selected destination by appending
> +    # 'logDestination' to the JVM invocation line
> +    sed -i "/^java/ s/$/ ${logDestination}/" JQuake.sh

I think I don't understand what `logDestination` is doing inside the script. Also, it felt like the command would have gotten messier if I were to inline the expansion of `logOutput`, but I guess not...
