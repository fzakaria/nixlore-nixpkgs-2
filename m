From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2021.11.02 -> 2022.01.03
Date: Mon, 10 Jan 2022 14:15:06 +0000
Message-ID: <153770.c1008913371@nixpkgs.nixlore.dev>
In-Reply-To: <153770@nixpkgs.nixlore.dev>
References: <153770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153770#issuecomment-1008913371
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been unable to figure out the path issue within the check phase. An alternative possibility is what I pushed up -- using passthru.tests to just deal with it in its own environment. @thiagokokada I know that the last thing you want to do is add passthru.tests to more random stuff, but I'm not sure how else to get this solved!

My issue is not using `passthru.tests` per se (after that last discussion we had it seems ugly, but fine).

However using `pasthru.tests` to allow cloning a repository is a big no-no, even if it works. If you really need a clone of the repository instead of the tarball, please use `fetchFromGitHub { leaveDotGit = true; };` instead. You may also need `deepClone = true;`, if you need a deep clone instead of a shallow clone.
