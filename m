From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sun, 24 Jan 2021 11:22:56 +0000
Message-ID: <92782.rc563277153@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc547379151@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc547379151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r563277153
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

I'm not sure if hard linking is something that is commonly done in Nixpkgs and whether it has any particular advantages or disadvantages. A very naive grep-based investigation shows that copying files is done much more frequently than hardlinking, so I'd probably just keep the `cp`.

```shell
$ cd nixpkgs
$ rg "cp[ ][^(-r)]" | wc -l
1451
$ rg "ln[ ][^(-s)]" | wc -l
29
```
