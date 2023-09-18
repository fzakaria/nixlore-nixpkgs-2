From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Mon, 18 Sep 2023 11:48:16 +0000
Message-ID: <253154.c1723249863@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-1723249863
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to be able to point to the `pyproject.toml` file directly? So Nix could:
- Parse that TOML
- Read its `build-backend.requirements`
- If there's none, default to setuptools + wheel [as PEP-518 explains](https://peps.python.org/pep-0518/#build-system-table).
- Try to find them by name from the current `python3.pkgs`

Hopefully most derivation definitions could be dramatically simplified.
