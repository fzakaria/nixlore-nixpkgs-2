From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: Fix cross compilation and allow disable of SDL
Date: Mon, 18 Sep 2023 09:24:07 +0000
Message-ID: <253638.rc1328457965@nixpkgs.nixlore.dev>
In-Reply-To: <253638.rc1328020244@nixpkgs.nixlore.dev>
References: <253638@nixpkgs.nixlore.dev> <253638.rc1328020244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253638#discussion_r1328457965
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jimtcl/default.nix b/pkgs/development/interpreters/jimtcl/default.nix
> @@ -27,15 +30,16 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      pkg-config
>      asciidoc
> -  ];
> +  ] ++ (lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) buildPackages.jimtcl);

> Splicing already gets us the buildPackages version, remember to remove the argument

Are you sure? My tests give me infinite recursion. 😉 This will work with tcl but not with `jimtcl`. I switched to `tcl` again to make this work.

> Is the package needed on all cross or only when build can't execute host

Probably needed only for execution.
