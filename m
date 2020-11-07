From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Sat, 07 Nov 2020 08:04:56 +0000
Message-ID: <102594.c723416029@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-723416029
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That long rebuild has finally failed (with a timeout error cry):

Sorry to put you into that long rebuild, I should have foreseen this might take too long..

> While trying to run `ffplay` for an audio stream it fails to create a OpenGL window to render audio spectrum timeline:

Those opengl errors are not related to this PR, but to the impurity of the way we enable opengl on NixOS... I don't know how to explain this, but I _think_, that switching a system profile that includes a change to opengl should require a reboot.. So perhaps (not necessarily it'd be worth your testing time) with a reboot you should be able to choose what branch you'd want to apply these patches.

> Thank you, @doronbehar and @gebner for your fixes! I’ll stick to these two patches until they get merged to the stable release.

You are welcome. It will definitely take some time for these to reach the channels, considering that #102216 targets branch `staging`, and that me and the maintainers of this module have a sort of disagreement.

@worldofpeace Perhaps after https://github.com/NixOS/nixpkgs/pull/102840 we'd be able to get a better decision regarding what qt versions to put into the closure?
