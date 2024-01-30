From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 30 Jan 2024 01:25:53 +0000
Message-ID: <251687.rc1470462852@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1470445585@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1470445585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1470462852
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  dontNpmInstall = true;
> +  installPhase = ''
> +    runHook preInstall
> +
> +    out_cryptpad="$out/lib/node_modules/cryptpad"
> +
> +    mkdir -p "$out_cryptpad"
> +    cp -r . "$out_cryptpad"

I'll admit I have no idea of how npm works otherwise I wouldn't have resorted to cp here -- I think I ran into troubles where it expected the source tree to be writable or something like that?
I'll give it a new shot as well as `postFixup` next weekend, it's about time I'd clean up the branch a bit to get it ready for merging...
