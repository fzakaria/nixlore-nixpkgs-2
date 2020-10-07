From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages depending on qt5, use qt514 while all-packages.nix defaults to qt515, causing incompatibilities.
Date: Wed, 07 Oct 2020 16:20:34 +0000
Message-ID: <99937.c705046476@nixpkgs.nixlore.dev>
In-Reply-To: <99937@nixpkgs.nixlore.dev>
References: <99937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99937#issuecomment-705046476
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applications can be overridden to use a different Qt, libraries cannot.

This is essentially correct, but let me expand on it: 
1. Restriction imposed by Qt: Any derivation that depends on Qt must have only one Qt version in its entire transitive closure.
2. Applications can pick a particular version of Qt because nothing depends on them, so they can't violate restriction (1).
3. As a consequence of (1) + (2), every library must be built with every version of Qt, so that applications have all their library dependencies available. Therefore, libraries don't get to pick a Qt version.
