From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python dependencies are no longer checked
Date: Sat, 02 Dec 2023 21:23:37 +0000
Message-ID: <253131.c1837257045@nixpkgs.nixlore.dev>
In-Reply-To: <253131@nixpkgs.nixlore.dev>
References: <253131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253131#issuecomment-1837257045
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies are no longer checked at all, regardless of the value of `doCheck`. See https://github.com/NixOS/nixpkgs/issues/253872 for a repro.
(@lourkeur, can you update your description?)

More concretely, it is neither checked whether a requirement exists at all nor whether the required version matches.

I've confirmed this for `format = "setuptools"` (the default) and `format = "pyproject"`.

This is a major regression.
@FRidh, was this a deliberate design choice?

### Workaround

Add the following to your `buildPythonPackage` drv:
```nix
# Enable Python requirements check
dontUsePypaInstall = true;
nativeBuildInputs = [ pipInstallHook ];
```
