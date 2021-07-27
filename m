From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mergerfs: 2.32.4 -> 2.32.6
Date: Tue, 27 Jul 2021 10:00:43 +0000
Message-ID: <131636.rc677303198@nixpkgs.nixlore.dev>
In-Reply-To: <131636.rc677256138@nixpkgs.nixlore.dev>
References: <131636@nixpkgs.nixlore.dev> <131636.rc677256138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131636#discussion_r677303198
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/tools.nix b/pkgs/tools/filesystems/mergerfs/tools.nix
> @@ -1,30 +1,36 @@
> [...]
> +        rsync
> +        python3Packages.xattr
> +      ];
> +    in ''
> +      for program in $out/bin/mergerfs.*; do
> +        wrapProgram "$program" --prefix PATH: ${binPath}
> +      done
> +    '';

tbh, both solutions are absolutely fine. thanks for cleaning this up
