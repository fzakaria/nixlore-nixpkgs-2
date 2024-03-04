From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ostree-aarch64-unknown-linux-gnu-2023.2
Date: Mon, 04 Mar 2024 05:10:51 +0000
Message-ID: <249177.c1975744537@nixpkgs.nixlore.dev>
In-Reply-To: <249177@nixpkgs.nixlore.dev>
References: <249177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249177#issuecomment-1975744537
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. Seems like this is a python distutils issue. Somehow, it is trying to run `gcc` instead of whatever compiler is in `$CC`. Since distutils has been depreciated since python 3.12, this may be fixed by updating ostree, since the version we have in nixpkgs is a year out of date. I'll test when I have some more free time
