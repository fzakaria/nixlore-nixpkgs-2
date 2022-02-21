From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitUpdater: init
Date: Mon, 21 Feb 2022 17:59:09 +0000
Message-ID: <161144.c1047119645@nixpkgs.nixlore.dev>
In-Reply-To: <161144@nixpkgs.nixlore.dev>
References: <161144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161144#issuecomment-1047119645
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea with the `genericUpdater` is to be able to compose the updater from pieces. It does the following
1. list the available versions
2. find the latest of them
3. update the version in the derivation
4. generate the git commit command

For doing the first part, there are shell scripts to:
1. list available git tags
2. list available file versions from http where the files are organised in version subdirectories (for instance `https://pub.mate-desktop.org/releases/1.17/marco-1.17.0.tar.xz`)

And others can be added. Those are the two cases I am currently using. I want also to add (in a separate PR) another lister for files without the subdirectory for the version (for instance `http://download.enlightenment.org/rel/libs/efl/efl-1.26.2.tar.xz`).

Calling `genericUpdater` for them directly everywhere is becoming too repetitive. Thats why this PR defines two more specialized functions: `gitUpdater` and `httpTwoLevelsUpdater`.


We can make the version lister scripts available through functions in `pkgs.common-updater-scripts.versionListers`, as @jtojnar  propesed, but I would leave it for another PR.
