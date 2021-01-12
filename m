From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.2.0 -> 1.2.1
Date: Tue, 12 Jan 2021 02:03:38 +0000
Message-ID: <109069.rc555463230@nixpkgs.nixlore.dev>
In-Reply-To: <109069.patch.90438281efbb@nixpkgs.nixlore.dev>
References: <109069@nixpkgs.nixlore.dev> <109069.patch.90438281efbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109069#discussion_r555463230
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/default.nix b/pkgs/development/interpreters/bats/default.nix
> @@ -2,20 +2,15 @@
> [...]
>  
>    patchPhase = ''
>      patchShebangs ./install.sh
> -
> -    substituteInPlace ./libexec/bats-core/bats \
> -        --replace 'type -p greadlink readlink' 'type -p ${coreutils}/bin/readlink'
> -    substituteInPlace ./libexec/bats-core/bats-format-tap-stream \
> -        --replace grep ${gnugrep}/bin/grep

I'm less sure about this one.

It looks like `bats-format-tap-stream` was renamed `bats-format-pretty` in https://github.com/bats-core/bats-core/pull/246 (see: https://github.com/bats-core/bats-core/commit/3d7e49f642ab34b22c0068c43c8e671d0e03c84e#diff-870c4614c5e0940e0d7208f7d67375d3927f50ea8b87d2ef6d2638593105f78cR314), and I don't see any grep references in it.
