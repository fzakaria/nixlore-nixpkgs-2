From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Fri, 10 Feb 2023 01:32:58 +0000
Message-ID: <215551.rc1102188134@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1101925126@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1101925126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1102188134
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "+7SIZdvkdMYVgeklbqU0MHKc1VJnk9opqhsCmkg6bcI=";
> +  };
> +
> +  postUnpack = ''(
> +    cd "$sourceRoot/subprojects"
> +    cp -R --no-preserve=mode,ownership ${unity} unity
> +  )'';

Unfortunately, that's not a case here, as nix builds packages in offline sandbox to improve reproducibility.
Fetching subprojects manually gives control over the version of dependencies, so nix is able to build the same package with the same checksum independently from the changes on Unity repo.
I've tried to check how other packages using meson resolved that issue, and didn't find any better way to do that, but if anyone has better solution please let me know.
