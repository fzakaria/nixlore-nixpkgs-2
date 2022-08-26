From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Fri, 26 Aug 2022 03:35:00 +0000
Message-ID: <187960.rc955620079@nixpkgs.nixlore.dev>
In-Reply-To: <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r955620079
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -1,39 +1,69 @@
> [...]
> +    yarnCmd = "yarn --production --offline --frozen-lockfile --ignore-engines --ignore-scripts --lockfile ${yarnLock}";
> +  in ''
> +    ${yarnCmd} build-electron
> +    ${yarnCmd} build
> +  '';
>  
> -    install -m 444 -D ${appimageContents}/heroic.desktop -t $out/share/applications
> +  doDist = false;

It would be good to specify why this is set as false as a future reference.
