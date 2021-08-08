From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Sun, 08 Aug 2021 18:02:57 +0000
Message-ID: <131970.rc684809183@nixpkgs.nixlore.dev>
In-Reply-To: <131970.rc684795513@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.rc684795513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r684809183
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -15,17 +16,23 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fastnlo_toolkit";
> -  version = "2.3.1pre-2411";
> +  rev = "2823";

> So we're just dumping every variable into the sandbox from now on?

You imply that this PR sets a precedent, but `grep -rB3 "rev =" . | grep -A3 mkDerivation` disagrees with you.

> I was genuinely confused by the value of `rev` because it looks more like a short commit than a tag.

From the history, my guess is that the project used to run on svn, but not anymore. Yet they still have numerical git tags similar to svn revision id, I don't know how they calculate those, but they are still in use (for now?). I could rename it to `svn_rev`, that can be confusing in its own way.
