From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 17 Jul 2021 11:19:08 +0000
Message-ID: <130380.rc671679427@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.28503b6f324b@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.28503b6f324b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r671679427
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/power/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/power/default.nix
> @@ -54,13 +54,6 @@ stdenv.mkDerivation rec {
>      switchboard
>    ];
>  
> -  patches = [
> -    (substituteAll {
> -      src = ./dpms-helper-exec.patch;
> -      elementary_dpms_helper = elementary-dpms-helper;

We can remove dpms-helper from the rest of this derivation.

And maybe from Nixpkgs altogether if nothing else depends on it.

https://github.com/elementary/switchboard-plug-power/pull/163
