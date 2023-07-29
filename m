From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.mkDerivation: propagate pc deps for GHC >= 9.4
Date: Sat, 29 Jul 2023 18:51:15 +0000
Message-ID: <245611.c1656835366@nixpkgs.nixlore.dev>
In-Reply-To: <245611@nixpkgs.nixlore.dev>
References: <245611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245611#issuecomment-1656835366
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I am wondering if any of those packages could be affected by the too long argument list problem that I have been observing.

This is a possibility, but seems unlikely. I wonder if we could combat the arg list problem by adding a switch that limits propagation to those packages that have `meta.pkgConfigModules` set (this metadata is not entirely accurate at the moment). That would limit propagation for a known well tagged dependency tree.
