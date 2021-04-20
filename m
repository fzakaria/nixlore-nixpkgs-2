From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 20 Apr 2021 11:44:18 +0000
Message-ID: <119719.rc616604859@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615800721@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615800721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r616604859
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, vala, cmake }:
> +
> +let
> +  libevhtp = import ./libevhtp.nix {
> +    inherit stdenv lib fetchFromGitHub cmake libevent;
> +  };
> +  oniguruma = import ./oniguruma.nix { inherit stdenv lib fetchFromGitHub cmake; };
> +in stdenv.mkDerivation rec {

Unfortunately that reflects the state of upstream :unamused: 
`seaf-server` does not seem to respond to --help but requires [several options](https://github.com/haiwen/seafile-server/blob/master/server/seaf-server.c#L36) to run. (see ExecStart of seaf-server for a working example)

As for `seafile-admin`, it's part of the official distribution but also fails on python3 so I guess this is a leftover :shrug:.
It's not mentioned in the documentation either. It looks like something used before [setup-seafile.sh](https://github.com/haiwen/seafile-server/blob/master/scripts/setup-seafile.sh).
