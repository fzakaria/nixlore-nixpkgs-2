From: "haampie" <haampie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Mon, 02 Oct 2023 16:02:48 +0000
Message-ID: <253751.c1743294685@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-1743294685
X-GitHub-Login: haampie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing `setuptools` is not enough, you have to import it too to let setuptools mess with `sys.path` s.t. `import disutils` works.

So, meson should import setuptools before importing disutils if distutils fails to import directly, and meson doesn't do this
