From: "kmittman" <kmittman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: Questions about maintaining CUDA-related packaging
Date: Mon, 27 Feb 2023 22:56:04 +0000
Message-ID: <217780.c1447238218@nixpkgs.nixlore.dev>
In-Reply-To: <217780@nixpkgs.nixlore.dev>
References: <217780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217780#issuecomment-1447238218
X-GitHub-Login: kmittman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SomeoneSerge 
Unfortunately I don't really have a solution for the assumption that all of the components are installed in one place, i.e. `/usr/local/cuda/` - it's been that way for so long that decoupling the install paths has been _problematic_ I can attest to it, had changed the libcublas install path in CUDA 10.1 and due to popular demand, had to revert that change in a later version

EDIT: some keyboard shortcut submitted early.

As I was saying, it is non-trivial and there are rpath constraints as well. But yes, please go ahead and file a request in that GitHub repo. Perhaps creating a CMake "stub" per component would be beneficial? Otherwise open to suggestions.
