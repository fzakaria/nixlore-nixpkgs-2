From: "rail" <rail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Wed, 19 Jan 2022 02:08:22 +0000
Message-ID: <152626.c1016009673@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1016009673
X-GitHub-Login: rail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see also https://github.com/cockroachdb/cockroach/issues/75117

> I also apparently am unable to connect to the cockroach web dashboard (`localhost:8080`). I'm getting errors in my console because various javascript files have the mime type of `text/plain`.

Apparently, the console (web UI) code is not properly built if you use the tarball :/
I wonder if we should use `fetchFromGitHub` with `fetchSubmodules = true` and add `git` to `buildDependencies`. What do you think?
