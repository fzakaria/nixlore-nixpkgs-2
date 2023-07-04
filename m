From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Tue, 04 Jul 2023 15:19:11 +0000
Message-ID: <237651.rc1252159191@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1251613131@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1251613131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1252159191
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    # slipstream is very finniky about having specific
> +    # folders at startup, so wrapper creates them for it.
> +    # this is because slipstream expects to be started from
> +    # archive it comes from, but we can't do that since
> +    # we need the mods directory to be writable.
> +    # see: https://github.com/Vhati/Slipstream-Mod-Manager/blob/85cad4ffbef8583d908b189204d7d22a26be43f8/src/main/java/net/vhati/modmanager/cli/SlipstreamCLI.java#L105
> +    makeWrapper ${jdk}/bin/java $out/bin/${pname} \
> +      --run 'echo $XDG_DATA_HOME > $HOME/debug' \

? Nope. Sorry, I'm a bit confused, but how would it be possible to run this without `makeWrapper`? I thought this was in the same vein as what you suggested :)
