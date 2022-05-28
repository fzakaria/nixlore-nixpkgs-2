From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Sat, 28 May 2022 15:08:32 +0000
Message-ID: <174578.c1140280789@nixpkgs.nixlore.dev>
In-Reply-To: <174578@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#issuecomment-1140280789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I do not think splitting is bad because yours is `libreoffice-bin` not really `libreoffice` by the common attribute naming nomenclature.

If there is a source build version and a downloaded and patched version, then both names should exist. If there is only one version the name should be libreoffice and the information that it is not source build should eventually be in meta when people figured out how they want to do that.

> I propose to move forward with the current working update script written in nix.

I don't agree with that. There are good reasons why update scripts are not written in nix and have no tests. They are a bit flimsy and especially the ones that parse websites are fragile and cannot be made future proof. Ideally we would want to use some kind of API instead.

> is not constructive and leads nowhere (especially when the update script is currently working as intended).

You described a bug in the update script to me and I wanted to imply that it should be fixed because most other update scripts also can do that in one run.

PS: Just the fact that something works does not make it a good solution to a problem. It can work and at the same time be an ugly solution which shouldn't really be done.
