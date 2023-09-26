From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 20:39:14 +0000
Message-ID: <254813.rc1337756306@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1337556862@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1337556862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337756306
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/tools.nix b/pkgs/tools/networking/rosenpass/tools.nix
> @@ -0,0 +1,36 @@
> [...]
> +        rosenpass
> +        wireguard-tools
> +      ];
> +    in
> +    ''
> +      install -D $src/rp $out/bin/rp
> +      install -D $src/doc/rp.1 $out/share/man/man1/rp.1
> +      wrapProgram $out/bin/rp --prefix PATH : ${lib.makeBinPath rpDependencies}

`envsubst.meta.mainProgram` is not set, I'll set it in this PR.
