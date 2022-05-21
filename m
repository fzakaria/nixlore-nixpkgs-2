From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gollum: 5.2.1 -> 5.2.3
Date: Sat, 21 May 2022 23:30:51 +0000
Message-ID: <171053.rc878771604@nixpkgs.nixlore.dev>
In-Reply-To: <171053.rc878594887@nixpkgs.nixlore.dev>
References: <171053@nixpkgs.nixlore.dev> <171053.rc878594887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171053#discussion_r878771604
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gollum/default.nix b/pkgs/applications/misc/gollum/default.nix
> @@ -1,37 +1,21 @@
> [...]
> -    mkdir -p $out/bin
> -    makeWrapper ${env}/bin/gollum $out/bin/gollum \
> -      --prefix PATH ":" ${lib.makeBinPath [ git docutils perl]}
> -    makeWrapper ${env}/bin/gollum-migrate-tags $out/bin/gollum-migrate-tags \
> -      --prefix PATH ":" ${lib.makeBinPath [ git ]}
> -  '';
> -
> -  passthru.updateScript = bundlerUpdateScript "gollum";

Sounds good, but now I'm getting an eval error again ;)

```
$ nix shell .#gollum.updateScript
error: undefined variable 'bundlerUpdateScript'

       at /nix/store/zk5d4z6l5znpbxqlaq1j9bbflwyii3ig-source/pkgs/applications/misc/gollum/default.nix:13:27:

           12|
           13|   passthru.updateScript = bundlerUpdateScript "gollum";
             |                           ^
           14|


```
