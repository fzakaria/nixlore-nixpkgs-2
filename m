From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix is not building on Darwin
Date: Thu, 12 Aug 2021 01:36:43 +0000
Message-ID: <132675.c897278832@nixpkgs.nixlore.dev>
In-Reply-To: <132675@nixpkgs.nixlore.dev>
References: <132675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132675#issuecomment-897278832
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Digging around, commit [98dcfcf](https://github.com/NixOS/nixpkgs/commit/98dcfcfeb80477315f7faa995d677f919500f8b5) (mkvtoolnix: 56.0.0 -> 59.0.0, 2021-07-15) replaced `stdenv.mkDerivation` with `mkDerivation` provided by `libsForQt.callPackage`, which is the right thing to do as I understand when building Qt applications

Actually that's been obsoleted since then. Using `stdenv.mkDerivation` is fine, but you will also need to add `wrapQtAppsHook`.
