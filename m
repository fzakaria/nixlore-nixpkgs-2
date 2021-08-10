From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Tue, 10 Aug 2021 22:58:56 +0000
Message-ID: <127932.rc686375669@nixpkgs.nixlore.dev>
In-Reply-To: <127932.rc682095938@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.rc682095938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r686375669
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  # https://issues.dlang.org/show_bug.cgi?id=19553
> +  hardeningDisable = [ "fortify" ];
> +
> +  postUnpack = ''
> +    patchShebangs .

I don't know, so left it as-is (but moved to `patchPhase` nonetheless)
