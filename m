From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 10 Nov 2022 03:45:00 +0000
Message-ID: <189539.c1309729036@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1309729036
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada It's alright.

@fricklerhandwerk I'm going to keep it like this, but I'd really appreciate a review of the documentation (as you didn't respond to my previous request for one). I want it to be ~perfect before branch-off/before 21.11, hopefully.

@delroth I've addressed your issues in #200470, but I also wanted to comment on a few things that we didn't fix in #dev or the linked PR:

> `nativeBuildInputs = [ python3 ];` needs to be manually added if a package requires a node-gyp build. I don't know if that's good or bad or just needs to be documented, just making a note of it in case it's not a deliberate decision.

This was deliberate. I don't see a reason for packages that don't use node-gyp to needlessly depend on Python 3 (yay, closure size).

> This new buildNpmPackage seems like it completely obsoletes `applications/version-management/sourcehut/fetchNodeModules.nix` by doing the same thing better :-) Yay for less custom "frameworks" in nixpkgs.

:) I'll get this switched over.

> I'm super excited to see something making nodejs/npm app packaging in nixpkgs better!

❤️ Yeah, me too.
