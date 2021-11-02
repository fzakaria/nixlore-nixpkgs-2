From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: fix cross
Date: Tue, 02 Nov 2021 18:01:05 +0000
Message-ID: <144093.rc741343097@nixpkgs.nixlore.dev>
In-Reply-To: <144093.rc740732267@nixpkgs.nixlore.dev>
References: <144093@nixpkgs.nixlore.dev> <144093.rc740732267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144093#discussion_r741343097
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
> @@ -39,10 +39,10 @@ stdenv.mkDerivation rec {
>  
>  
>    nativeBuildInputs = [
> +    glib

It might be propagated by something, but it looks needed:
https://gitlab.freedesktop.org/spice/spice/-/blob/master/server/event-loop.c#L128

(I hope it's the right repo)
