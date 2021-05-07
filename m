From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Fri, 07 May 2021 11:39:02 +0000
Message-ID: <121937.rc628142548@nixpkgs.nixlore.dev>
In-Reply-To: <121937.rc627770537@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.rc627770537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r628142548
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  outputs = [ "out" "lib" ];
> +
> +  installPhase = ''
> +    mkdir -p $lib/libexec
> +    mv optparse.bash $lib/libexec/
> +    mkdir -p $out/bin
> +    ln -s $lib/libexec/optparse.bash $out/bin/optparse.bash

`optparse.bash` is meant to be `source`d in bash scripts instead of executed.

The .bash extension appears in [the project README](https://github.com/nk412/optparse#readme) and [the example script](https://github.com/nk412/optparse/blob/master/sample_head.sh), so it would still be needed.
