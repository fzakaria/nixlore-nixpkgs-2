From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qtah*: Fix build and mark as unbroken
Date: Tue, 02 Mar 2021 05:57:19 +0000
Message-ID: <114791.c788636027@nixpkgs.nixlore.dev>
In-Reply-To: <114791@nixpkgs.nixlore.dev>
References: <114791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114791#issuecomment-788636027
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @turboMaCk, thanks kindly for fixing this.  I'm fine with this as is, but there are some things I don't understand:

Is it proper to add `wrapQtAppsHook` or use `dontWrapQtApps` for Qt libraries?  The manual doesn't say, and `qtah-cpp-qt5` and `qtah-qt5` only have Qt libraries, not executables.  `qtah-examples` has an executable.  (And yes, it doesn't look simple to add `dontWrapQtApps` to the derivation...)

How much does it matter whether `wrapQtAppsHook` is in `nativeBuildInputs` in particular?  Here and also in my repo's qtah-examples derivation, `buildDepends` seems to work but that makes it end up in `propagatedBuildInputs` instead.  It doesn't seem like there's a perfect fit for `nativeBuildInputs` though (`buildTools` perhaps).

Just points of curiousity though :).

> haskell-src, hoppy-std, and hoppy-generator

Would you mind unmarking hoppy-runtime and hoppy-docs too please?  The former at least is required for Qtah.
