From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Mon, 04 Sep 2023 14:37:45 +0000
Message-ID: <253113.rc1315020921@nixpkgs.nixlore.dev>
In-Reply-To: <253113.rc1314683009@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.rc1314683009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1315020921
X-GitHub-Login: TheBrainScrambler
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

It's not strictly needed, but is more idiomatic and thus easier to read.
https://discourse.nixos.org/t/when-to-use-substituteinplace-functions-vs-a-patch/11073/10
