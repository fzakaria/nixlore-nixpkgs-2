From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Wed, 07 Jun 2023 16:57:23 +0000
Message-ID: <236278.rc1221917836@nixpkgs.nixlore.dev>
In-Reply-To: <236278.rc1219823796@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev> <236278.rc1219823796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#discussion_r1221917836
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/default.nix b/pkgs/tools/security/ronin/default.nix
> @@ -12,8 +12,18 @@ bundlerApp {
> [...]
> +    # ruby-yasm requires that yasm binary is in $PATH
> +    "yasm"
>    ];
>  
> +  buildInputs = [ pkgs.yasm ];
> +
> +  postBuild = ''
> +    cp ${lib.makeBinPath [ pkgs.yasm ]}/yasm $out/bin

The right thing to do here is to patch any place that calls the `yasm` binary with an explicit call to `"${pkgs.yasm}/bin/yasm"`. One might also make an argument that since this is a library, the dependency only manifests itself once the *caller* needs `yasm` and so it should be incumbent on the caller to wrap their binaries such that `PATH` includes `yasm`. I think I disagree with the second stance, but the first requires a bit of hunting through Ronin's source code to find references to the `yasm` binary and then craft a `substituteInPlace` call to patch them out.
