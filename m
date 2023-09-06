From: "spott" <spott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipx: virtual environment symlink points to nix store path instead of nix profile path
Date: Wed, 06 Sep 2023 20:44:43 +0000
Message-ID: <171429.c1709091209@nixpkgs.nixlore.dev>
In-Reply-To: <171429@nixpkgs.nixlore.dev>
References: <171429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171429#issuecomment-1709091209
X-GitHub-Login: spott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `PIPX_DEFAULT_PYTHON` can be set by adding `makeWrapperArgs = ["--set PIPX_DEFAULT_PYTHON ${nix_profile_path_for_python}"]` to the `buildPythonPackage` function.

Unfortunately, there is the issue that this kind of breaks purity for the pipx package if you depend on a profile path within a derivation.  Is there a way to prevent the GC from cleaning up the locations?
