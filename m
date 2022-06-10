From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonImportsCheck fails to detect missing runtime setuptools dependency
Date: Fri, 10 Jun 2022 01:06:15 +0000
Message-ID: <133032.c1151771857@nixpkgs.nixlore.dev>
In-Reply-To: <133032@nixpkgs.nixlore.dev>
References: <133032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133032#issuecomment-1151771857
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to look into this: it looks like all inputs (including setuptools) are put onto the PYTHONPATH from the beginning of the build; I don't know of a way to distinguish dependencies based on where they came from or what phase needs them.
If someone picks this up: I do have some suggestions for cleanup/consistency in https://github.com/SFrijters/nixpkgs/commit/b8d0bdbca3c1ac60814d84b2f4ae5e6ee6e18c9a .
