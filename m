From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] time-ghc-modules: init at 1.0.0
Date: Fri, 08 Oct 2021 05:34:28 +0000
Message-ID: <140847.rc724712907@nixpkgs.nixlore.dev>
In-Reply-To: <140847.rc724479825@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev> <140847.rc724479825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847#discussion_r724712907
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  buildPhase = ''
> +    mkdir -p $out/bin
> +    cp ./time-ghc-modules $out/bin/time-ghc-modules
> +    wrapProgram $out/bin/time-ghc-modules --prefix PATH : ${lib.makeBinPath [ sqlite python3 coreutils findutils gnused ]}
> +
> +    mkdir -p $out/bin/scripts
> +    cp ./scripts/process $out/bin/scripts/process

Okay, I took a stab at this, let me know if it's what you had in mind!
