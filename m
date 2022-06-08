From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: add build C/C++ compiler to depsBuildBuild
Date: Wed, 08 Jun 2022 19:03:21 +0000
Message-ID: <176936.c1150287545@nixpkgs.nixlore.dev>
In-Reply-To: <176936@nixpkgs.nixlore.dev>
References: <176936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176936#issuecomment-1150287545
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is just as incomprehensible to me as the original issue.  Clearly we already have a working compiler as a dependency, configure finds it, and other packages build fine with it.  What was going wrong here?  And why does the compiler from `buildPackages.stdenv.cc` work?  Is it another gcc version, does it include extra libraries (like `libm`?)?

Apparently we're already using `depsBuildBuild = [ buildPackages.stdenv.cc ]` 89 times in nixpkgs, so this seems to be a pretty common issue.
