From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-dav: 0.20.0 -> 0.30.6
Date: Thu, 03 Dec 2020 08:48:52 +0000
Message-ID: <105519.rc534944383@nixpkgs.nixlore.dev>
In-Reply-To: <105519.rc532997675@nixpkgs.nixlore.dev>
References: <105519@nixpkgs.nixlore.dev> <105519.rc532997675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105519#discussion_r534944383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -2,31 +2,27 @@
> [...]
> -  checkInputs = with python3Packages; [
> -    pytest
> -  ];
> -
> -  checkPhase = ''
> -    pytest
> -  '';
> +  doCheck = false;

> 0.30.6 doesn't come with any tests

Maybe they do not ship them on pypi. You could try the official tarball release.

> and `pythonImportsCheck = [ "etesync-dav" ]` fails.

Oh that can happen with applications which are not supposed to be imported. I thought it was a module.

> What do you recommend the best solution is in this case?

Just disable the tests or try the source repo tarball.

> I wrote a nix test myself, but I still left doCheck = false. Is this fine?

Yeah, this is fine.
