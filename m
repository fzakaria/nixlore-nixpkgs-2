From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When specifying leaveDotGit within fetchFromGitHub, it fails with an error unless fetchSubmodules is also set.
Date: Mon, 28 Dec 2020 16:27:10 +0000
Message-ID: <107556.c751774279@nixpkgs.nixlore.dev>
In-Reply-To: <107556@nixpkgs.nixlore.dev>
References: <107556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107556#issuecomment-751774279
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[According to edolstra](https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-133409465) the preferred solution is:

> For packages that really need `.git`, the solution is to just tar the entire tree and put it some place where it can be downloaded using `fetchurl`.

I was in the same situation previously and just [ended up fixing the build system upstream](https://github.com/gnuplot/gnuplot/commit/ef315e6f148bb3144726246cbf396aad53e3a000) to build without git.
