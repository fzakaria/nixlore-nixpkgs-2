From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3.pkgs.maturin: PEP 517 build backend
Date: Mon, 26 Oct 2020 15:12:09 +0000
Message-ID: <101771.rc512037504@nixpkgs.nixlore.dev>
In-Reply-To: <101771.patch.7cf2ebb810fa@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev> <101771.patch.7cf2ebb810fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771#discussion_r512037504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maturin/0001-Don-t-build-maturin-executable.patch b/pkgs/development/python-modules/maturin/0001-Don-t-build-maturin-executable.patch
> @@ -0,0 +1,53 @@
> [...]
> +-        # run this after trying to build with cargo (as otherwise this leaves
> +-        # venv in a bad state: https://github.com/benfred/py-spy/issues/69)
> +-        install.run(self)
> +-
> +-        target = os.path.join(self.install_scripts, executable_name)
> +-        os.makedirs(self.install_scripts, exist_ok=True)
> +-        self.copy_file(source, target)
> +-        self.copy_tree(

this is now done with 0003 and `packages = ...`
