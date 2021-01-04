From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Mon, 04 Jan 2021 13:40:37 +0000
Message-ID: <108378.c753980544@nixpkgs.nixlore.dev>
In-Reply-To: <108378@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#issuecomment-753980544
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dontUseSetuptoolsCheck = true;

We actually need to disable that hook by default; projects hardly ever use `python setup.py test`, support has been dropped from setuptools recently as well, and projects are switching to `pyproject.toml`, in which case we won't have a default phase anymore.
