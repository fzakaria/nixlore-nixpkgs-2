From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.resolvelib: 0.7.1 -> 0.5.5
Date: Sun, 08 Aug 2021 12:41:16 +0000
Message-ID: <133064.c894791931@nixpkgs.nixlore.dev>
In-Reply-To: <133064@nixpkgs.nixlore.dev>
References: <133064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133064#issuecomment-894791931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if we could move the ansible stack out of pythonPackages. Then we could start using overrides for its dependencies and leave resolvelib within pythonPackages as it is. 

There are three python packages that use ansible in their propagatedBuildInputs:

- pytest-ansible; wants python3Packages.ansible
- ansible-kernel, wants python3Packages.ansible
- ansible-lint, wants python3Packages.ansible-base

So we're not going to get away with just having buildPythonApplication. It's a shame.
