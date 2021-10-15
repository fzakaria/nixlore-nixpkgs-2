From: "GustavoPeredo" <GustavoPeredo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Fri, 15 Oct 2021 13:14:26 +0000
Message-ID: <141583.rc729808215@nixpkgs.nixlore.dev>
In-Reply-To: <141583.rc729217128@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.rc729217128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r729808215
X-GitHub-Login: GustavoPeredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -40,21 +40,57 @@ stdenv.mkDerivation rec {
> [...]
> +  autosave = "default_autosave";
> +  mapprefix = "/usr/;/lib;/var/cache/;!/";
> +  exeprefix = "!/usr/sbin/;!/usr/local/sbin/;/usr/;!/";
> +  processes = "default_maxprocs";
> +  sortstrategy = "default_sortstrategy";
> +
> +  patchPhase = ''
> +    ls

All done, they are now commented. I'll see if it passes the build tests and then remove comments and do some more polishing
