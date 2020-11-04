From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Wed, 04 Nov 2020 06:57:39 +0000
Message-ID: <102347.c721549357@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-721549357
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we don't have a qt-applications.nix, we have many packages built only for a specific qt version, declared in all-packages.nix and we don't know for sure if they are using 514 specifically because they really need to, or because they were falsley identified as broken with qt514.

In 78b8ce73c69 and 22167ae45fb @ttuegel you marked many such packages, while I suspect that they were broken because some of their inputs weren't part of `libsForQt5*`, but declared in the widest scope. I explained this false identification of the issue and fixed it in b5c6505e63d .

So, if someone is bothered that they have many qt versions in their closure, they should track down whatever it is that pulls these older qt versions, and see if pinning them to qt514 is justified. Before attempting to build a package with a different `libsForQt5*.callPackage`, one should use the Nix script with the explained usage in the 1st comment of https://github.com/NixOS/nixpkgs/pull/101369#issue-508276301 - to make sure that by changing `{libsForQt514 -> libsForQt5}.callPackage` there are no incompatible inputs suddenly present in the expression.

Even if a package doesn't use inconsistent qt versions and does not build with qt515, one should contact upstream and tell them. Ideally, a link to such an upstream issue should be added to where qt514 is pinned. And you know, if there's a patch or a new version available that fixes that ...

> This will make all Plasma users on NixOS 20.09 install two versions of Qt. :frowning_face: 

It's better to have more qt versions in the closure then broken packages.
