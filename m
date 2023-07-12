From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "irrd: init at 4.2.6"
Date: Wed, 12 Jul 2023 09:09:27 +0000
Message-ID: <242957.c1632137629@nixpkgs.nixlore.dev>
In-Reply-To: <242957@nixpkgs.nixlore.dev>
References: <242957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242957#issuecomment-1632137629
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW there are reasons we did it like this:
upstream pins on exact versions for all of its dependencies, since they expect to be installed in its own venv. a.k.a. not sharing installed dependencies with other applications.
https://github.com/irrdnet/irrd/blob/main/pyproject.toml#L18
The poetry2nix implementation of the packaging reflects this upstream wish to fully determine the dependencies they are running with.
