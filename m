From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 12:05:05 +0000
Message-ID: <99465.c704889490@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704889490
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that _if_ we switch to `python3Packages.callPackage`, we might as well do this:
>     – @doronbehar 

”This“ breaks the package: You'd have to substitute pyqt5 in the whole package definition. So it's better to choose one time in the `let` which pyqt5 to use and use that in the whole package. This can be done either by using `pythonPackages`, which is *always* the current python if you are called by `python*.callPackage', or by defining `myPyqt5 = …` or similarly and using it in the whole package. The first change is smaller than the second, and thus I chose it in the end.
