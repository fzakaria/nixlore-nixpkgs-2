From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications was removed without release notes (for the 21.05 release)
Date: Thu, 25 Mar 2021 06:44:02 +0000
Message-ID: <117542.c806405312@nixpkgs.nixlore.dev>
In-Reply-To: <117542@nixpkgs.nixlore.dev>
References: <117542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117542#issuecomment-806405312
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, good that you mention this. There were a bunch of Qt5/KDE changes before this one, and we never really finished it either.

To reduce the mixing of Qt versions a separate extension was created, `qt5-packages.nix`, that should contain Qt packages. In the top-level, one should inherit then the version of the package one wants. It is my understanding that not all KDE applications build with a certain Qt version, and hence it was removed. We should revisit this, and the creation of a lot of Qt/KDE aliases before branch-off.
