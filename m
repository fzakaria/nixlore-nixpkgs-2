From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: clean up usages of `cp -n`
Date: Mon, 05 Jun 2023 23:54:56 +0000
Message-ID: <236109.c1577699332@nixpkgs.nixlore.dev>
In-Reply-To: <236109@nixpkgs.nixlore.dev>
References: <236109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236109#issuecomment-1577699332
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why we copy `ckProfiler` from `composable_kernel` into it's own output is because hydra will not cache since it will exceed the output limit. This needs to be changed to ensure we cache.
We should probably do something like #230881. CC @kira-bruneau
