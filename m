From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.35.1 -> 0.36.0
Date: Tue, 25 Oct 2022 13:02:11 +0000
Message-ID: <197699.c1290518111@nixpkgs.nixlore.dev>
In-Reply-To: <197699@nixpkgs.nixlore.dev>
References: <197699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197699#issuecomment-1290518111
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `npm rebuild` only touches dependencies as far as I know, and `npm install` is the only command that runs the `prepare` script.

Ah, good to know! (I probably thought I'd looked that up when I was mucking around with node2nix but never actually did.) I suppose if enough packages are broken from that, we could add a bit to run a few select scripts like `prepare` (if they exist) after rebuild but before install (but this is the first package I've heard about broken by that change)

For this package, `npm run build` can be done in a `postRebuild` hook and does seem to make it work when testing that locally
