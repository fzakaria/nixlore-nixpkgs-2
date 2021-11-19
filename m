From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Fri, 19 Nov 2021 11:36:23 +0000
Message-ID: <146601.c973996908@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#issuecomment-973996908
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there maybe a way to make shellcheck assume bash by default?

Yes, `--shell=bash`. Unfortunately then you have to pick out the false positives from the already huge output. A quick ~`git grep /bin/sh | wc -l` shows 452~ `git grep -F '#!/bin/sh' | wc -l` shows 101 results…
