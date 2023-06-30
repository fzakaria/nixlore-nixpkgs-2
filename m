From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.molecule{,-docker}: init
Date: Fri, 30 Jun 2023 06:10:55 +0000
Message-ID: <156612.rc1247474711@nixpkgs.nixlore.dev>
In-Reply-To: <156612.patch.37b0af5e6ccb@nixpkgs.nixlore.dev>
References: <156612@nixpkgs.nixlore.dev> <156612.patch.37b0af5e6ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156612#discussion_r1247474711
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jp0djj69w0vw2697yr471zdkvd4smggcfvan5z8v6f0wncz0an8";
> +  };
> +
> +  postPatch = ''

Maybe it is more useful to use [pythonRelaxDeps](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh), as an example it's used at [ansible-doctor](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/ansible/doctor.nix).
