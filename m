From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: go-modules -> goModules
Date: Mon, 24 Jul 2023 08:46:08 +0000
Message-ID: <242905.c1647481384@nixpkgs.nixlore.dev>
In-Reply-To: <242905@nixpkgs.nixlore.dev>
References: <242905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242905#issuecomment-1647481384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~We shouldn't have to revert this change.~~ (Only changing the name is smart move without causing more regressions in things that already adopted the new variable name.) Everything mentioned that broke with it, was hanging on a thin string and only worked as long as the FOD worked. Those packages have been only hold together by the FOD and aren't properly maintained.

> But it can wait.

This situation has been like this at least since the go bump from 1.19 to 1.20 and probably before. We should mark all those packages broken to finally get some maintainer attention, so that they fix their packages.

> go vendoring is buggy :(

Go vendor is first a bitch and if anything is off, it breaks.
