From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 12:15:11 +0000
Message-ID: <109477.c766338449@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#issuecomment-766338449
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PeterZainzinger Actually I do think the issue is in our side. We need to do the build in two steps, the first one will download the deps and the second one will build the derivation. I gave it a try in this branch: https://github.com/thiagokokada/nixpkgs/commit/e2e30e0777fe64783109a2a52edda091921d9f3d

It almost works, the dependency resolution now works correctly. But it fails later on with `Unable to open file /build/flutter/bin/cache/flutter_tools.snapshot for writing snapshot`. The old `HOME=../..` trick seems to not work anymore.

If someone knows how to fix this issue it would be welcome.
