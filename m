From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: 0.pre+unstable=2021-08-30 -> unstable-2022-10-22
Date: Wed, 26 Oct 2022 11:00:34 +0000
Message-ID: <197698.rc1005534094@nixpkgs.nixlore.dev>
In-Reply-To: <197698.rc1005089239@nixpkgs.nixlore.dev>
References: <197698@nixpkgs.nixlore.dev> <197698.rc1005089239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197698#discussion_r1005534094
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/uxn/default.nix b/pkgs/applications/emulators/uxn/default.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation rec {

More recently, the use of `rec` is being avoided, because it triggers some undesirable behaviors like infinite recursions and bad interaction with overriding mechanisms.

In this specific case, just get rid of `pname` references around the code. It should suffice for now.
