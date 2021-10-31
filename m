From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.4.1 -> 1.5.0
Date: Sun, 31 Oct 2021 21:39:03 +0000
Message-ID: <143829.rc739879676@nixpkgs.nixlore.dev>
In-Reply-To: <143829.rc739659484@nixpkgs.nixlore.dev>
References: <143829@nixpkgs.nixlore.dev> <143829.rc739659484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143829#discussion_r739879676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -1,14 +1,10 @@
> [...]
> -  name = "${pname}-${version}";
> -
> -  owner = "rubjo";
> -  repo = pname;
> -  rev = "v${version}";
> +  version = "1.5.0";
> +in
> +fetchzip {

Since the fetchers are fixed output derivations this will only be a problem if there is no cache.

Also now only the file that we really need is fetched which I guess is the main reason.
