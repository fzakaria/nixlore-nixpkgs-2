From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyenv: init at 1.2.20
Date: Sat, 08 Aug 2020 22:17:30 +0000
Message-ID: <94769.c670979620@nixpkgs.nixlore.dev>
In-Reply-To: <94769@nixpkgs.nixlore.dev>
References: <94769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94769#issuecomment-670979620
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some thorny challenges. For example, `PYENV_ROOT` wants to point to where all of the scripts are installed. This is somewhere in the store. `PYENV_ROOT` informs the location of where `pyenv install` puts Python versions. Since this is (by default) an immutable store path, things don't work.

All in all, it seems pyenv will be difficult to effectively wire up with Nix.

https://nixos.org/nixos/packages.html?attr=poetry&channel=nixpkgs-unstable&query=poetry manages to bring along Python in a way that works, so I'm going to leave that link here for future searches.

Of course, this means you can't use an arbitrary Python version (via the linked Poetry Nix package).
