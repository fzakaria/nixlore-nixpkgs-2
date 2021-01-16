From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.2.0 -> 1.2.1
Date: Sat, 16 Jan 2021 08:19:36 +0000
Message-ID: <109069.rc558825127@nixpkgs.nixlore.dev>
In-Reply-To: <109069.rc555516752@nixpkgs.nixlore.dev>
References: <109069@nixpkgs.nixlore.dev> <109069.rc555516752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109069#discussion_r558825127
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/default.nix b/pkgs/development/interpreters/bats/default.nix
> @@ -1,24 +1,32 @@
> [...]
>  
> -    substituteInPlace ./libexec/bats-core/bats \
> -        --replace 'type -p greadlink readlink' 'type -p ${coreutils}/bin/readlink'
> -    substituteInPlace ./libexec/bats-core/bats-format-tap-stream \
> -        --replace grep ${gnugrep}/bin/grep
> +  installPhase = ''
> +    ./install.sh $out
> +    wrapProgram $out/bin/bats --suffix PATH : "${lib.makeBinPath [ bash coreutils gnugrep ]}"

Only thing I can think about are shebangs on darwin.
