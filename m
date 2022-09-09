From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Tree-sitter: rewrite update script partially in python
Date: Fri, 09 Sep 2022 21:57:51 +0000
Message-ID: <190083.r1102945520@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083#pullrequestreview-1102945520
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> It does not go all the way (yet), mainly because file wrangling & parallel execution was easier on the nix/bash side. But the fetching and (most of) the json wrangling is done in python now instead of bash/jq.

Mixing python and bash scripts seems messy to me. I'd prefer rewrite the whole `update.nix` in python and not passing data around.

Some notes:
- Builtin `urllib.request` for fetching. It should not be more complex than spawning `curl`.
- Builtin `threading` for concurrency.
- No `async` needed I think.
