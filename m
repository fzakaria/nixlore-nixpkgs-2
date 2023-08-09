From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonRelaxDepsHook fails to remove dependencies when `pythonRemoveDeps = true;`
Date: Wed, 09 Aug 2023 20:00:12 +0000
Message-ID: <248185.c1672064108@nixpkgs.nixlore.dev>
In-Reply-To: <248185@nixpkgs.nixlore.dev>
References: <248185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248185#issuecomment-1672064108
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some debugging: I'm fairly certain this is due to a naming issue with the whl. pkg_name
(https://github.com/NixOS/nixpkgs/blame/cd6d4800edca7c9765f40a4416569911d7952b30/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh#L81C14-L81C22)
is set to `minichain-unstable-2023-08-09` based on some print-statement debugging. But the actual wheel that is produced is `./minichain-0.3.1-py3-none-any.whl`.

Why are these names different? Why isn't the wheel named `minichain-unstable-2023-08-09-*.whl`?
