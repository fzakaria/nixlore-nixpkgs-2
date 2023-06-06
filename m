From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Tue, 06 Jun 2023 15:06:27 +0000
Message-ID: <236278.rc1219823796@nixpkgs.nixlore.dev>
In-Reply-To: <236278.patch.a18dd04d4670@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev> <236278.patch.a18dd04d4670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#discussion_r1219823796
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

If I am to understand everything here correctly, this line (and adding to `exes` above) are the meat of the changes here.

If that is so, I would like to see a different approach using `makeWrapper`. See here for an explanation of what I mean: https://nixos.org/manual/nixpkgs/stable/#packaging-executables-that-require-wrapping

You're 90% of the way there. I think you can just swap the `cp` here for a suitable `makeWrapper` invocation (and add `makeWrapper` to `nativeBuildInputs`) and be off to the races.
