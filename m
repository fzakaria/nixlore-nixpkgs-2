From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 26 Sep 2020 22:38:43 +0000
Message-ID: <98734.rc495502385@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495502385
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zerobin/default.nix b/pkgs/development/python-modules/zerobin/default.nix
> @@ -1,24 +1,28 @@
>  { stdenv

This may be out of scope of this PR, but... zerobin is more like an application, rather than a library, right? The manual says Python applications should not be packaged under python-modules:

> Python applications live outside of python-packages.nix and are packaged with buildPythonApplication.
> https://nixos.org/manual/nixpkgs/stable/#contributing

One factor in favor of moving this outside of python-modules (and maintaining Nix expressions of its dependencies separately with pip2nix or something): since 0bin [specifies exact dependency versions](https://github.com/Tygs/0bin/blob/v1.0.5/setup.cfg) (which makes sense for application-like projects), any version bump of its dependencies under python-modules would probably break 0bin's build.

I'm not sure where to put it in the pkgs directory hierarchy though. Perhaps `pkgs/applications/misc`...
