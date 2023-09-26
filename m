From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yadm
Date: Tue, 26 Sep 2023 09:52:05 +0000
Message-ID: <257078.c1735206026@nixpkgs.nixlore.dev>
In-Reply-To: <257078@nixpkgs.nixlore.dev>
References: <257078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257078#issuecomment-1735206026
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's surprising to me that yadm even still relies on a python 2 dependency. I was under the impression they had moved to python 3.

We have something called `resholve` ([see](https://github.com/abathur/resholve)) in nixpkgs that can be thought as a "bash compiler" that allows us to do static checks in shell scripts and make sure that we are building them correctly (e.g.: all runtime dependencies are declared correctly).

This is an amazing project, sadly `rehsolve` depends in [Oil shell](https://www.oilshell.org/), and Oil shell depends on Python 2.

However keep in mind that this is an build dependency: there is no reference of Python 2 at runtime.
