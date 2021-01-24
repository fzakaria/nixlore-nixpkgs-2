From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sun, 24 Jan 2021 17:34:33 +0000
Message-ID: <92782.rc563324285@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc547379151@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc547379151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r563324285
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildPhase = ''
> +    cd lib
> +    make install
> +  '';
> +
> +  postInstall = ''
> +    cp $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a

Ok, I have switched the two lines to hardlinking now.

> ln should be used when symlinking static libs in out or even mv

You are aware that we are not using symlinking here, right? I am now using hardlinking, which is a different concept which is why I am unsure if I should use it in derivations.
