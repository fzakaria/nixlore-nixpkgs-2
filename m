From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sat, 08 Aug 2020 19:34:48 +0000
Message-ID: <92782.rc467496994@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467493418@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467493418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r467496994
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, c-ares, cmake, libwebsockets_3_2, openssl }:

Do you mean add a comment here or in the actual file? 

In any case, the Netdata developers seem to have decided that it is necessary for them to fork Mosquitto. From what I can tell, this was done to accommodate some external callback functionality they require. Trying to build Netdata with the regular version of Mosquitto fails because of missing symbols/functions.
