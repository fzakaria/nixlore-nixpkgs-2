From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Mon, 04 Sep 2023 10:34:19 +0000
Message-ID: <253113.rc1314753576@nixpkgs.nixlore.dev>
In-Reply-To: <253113.rc1314683009@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.rc1314683009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314753576
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -av $out/opt/TickTick/* $out/opt/${final.pname}
> +    cp -av $out/usr/share/* $out/share
> +    rm -rf $out/usr $out/opt/TickTick
> +    ln -sf "$out/opt/${final.pname}/${final.pname}" "$out/bin/${final.pname}"
> +    sed -i \

@TheBrainScrambler What's the motivation for using `substituteInPlace` over `sed`? For future reference mainly, that `sed` should work on every build.
