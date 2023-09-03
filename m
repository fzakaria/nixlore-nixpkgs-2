From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wonderdraft: init at 1.1.7.3
Date: Sun, 03 Sep 2023 17:08:35 +0000
Message-ID: <253035.rc1314289939@nixpkgs.nixlore.dev>
In-Reply-To: <253035.r1608555150@nixpkgs.nixlore.dev>
References: <253035@nixpkgs.nixlore.dev> <253035.r1608555150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253035#discussion_r1314289939
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/wonderdraft/default.nix b/pkgs/applications/graphics/wonderdraft/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  sourceRoot = ".";
> +  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

I forgot to say that this needs `runHook preInstall` at the beginning and `runHook postInstall` at the end. After that, its fine.
