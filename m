From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: init at 0.2.0
Date: Tue, 10 May 2022 00:58:42 +0000
Message-ID: <172205.c1121744507@nixpkgs.nixlore.dev>
In-Reply-To: <172205@nixpkgs.nixlore.dev>
References: <172205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172205#issuecomment-1121744507
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NorfairKing looks like the version of setuptools_scm probably is older in 21.11.

I think you either will have to update `setuptools-scm` to version 6.4.0 or higher (I see 21.11 branch uses 6.3.2). This will also affect many packages, but is preferred. The good thing about setuptools-scm is that it should be used only for building so if all packages still build successfully then likely upgrade works.

Alternatively you can see if hatch-vcs can work with older version and patch up the code to remove this requirement.
