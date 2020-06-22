From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pip: allow setting reproducible temporary directory via NIX_PIP_INSTALL_TMPDIR
Date: Mon, 22 Jun 2020 12:28:07 +0000
Message-ID: <91272.c647485739@nixpkgs.nixlore.dev>
In-Reply-To: <91272@nixpkgs.nixlore.dev>
References: <91272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91272#issuecomment-647485739
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way pip will always listen to the TMPDIR var, also when not used within a Nix build, and also for other operations.

Maybe following is a better place https://github.com/pypa/pip/blob/642fb07337a084252ae43c6b596dc18e434b2807/src/pip/_internal/operations/install/wheel.py#L676. Something like `_temp_dir_for_testing = _temp_dir_for_testing or _os.environ.get("NIX_PIP_TMPDIR")`.
