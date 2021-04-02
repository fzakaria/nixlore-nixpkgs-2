From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-pluggy not buildable
Date: Fri, 02 Apr 2021 20:37:40 +0000
Message-ID: <117718.c812701931@nixpkgs.nixlore.dev>
In-Reply-To: <117718@nixpkgs.nixlore.dev>
References: <117718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117718#issuecomment-812701931
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can still be fixed by adding `setuptools_scm` to `nativeBuildInputs` for any derivations that fail in this way

What's happening is that `setuptools` doesn't find the `setuptools_scm` plugin when running the Nix build, so it attempts to impurely install the latest download of the plugin which is not Python-2-compatible.  Adding `setuptools_scm` to `nativeBuildInputs` provides a Python 2 compatible version
