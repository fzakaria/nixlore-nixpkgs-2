From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: fix desktop item
Date: Wed, 22 Sep 2021 03:58:28 +0000
Message-ID: <137096.rc713572634@nixpkgs.nixlore.dev>
In-Reply-To: <137096.patch.a008d288c388@nixpkgs.nixlore.dev>
References: <137096@nixpkgs.nixlore.dev> <137096.patch.a008d288c388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137096#discussion_r713572634
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
> @@ -30,12 +30,23 @@ in py.buildPythonApplication rec {
>  
>    patches = [
>      ./unlock_constraints.patch
> +    ./fix_desktop_item.patch

rather than a patch, how about using `substituteInPlace` ?
IMO it's a littlle more transparent what is happening and also it's more robust in case the file changes (even though this particular file has a low probability of changing).
