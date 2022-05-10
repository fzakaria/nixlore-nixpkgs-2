From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: only set mainProgram if isExecutable
Date: Tue, 10 May 2022 12:26:25 +0000
Message-ID: <172094.c1122323768@nixpkgs.nixlore.dev>
In-Reply-To: <172094@nixpkgs.nixlore.dev>
References: <172094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172094#issuecomment-1122323768
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this worth adding a comment to remind and explain?

We don't really have an appropriate place for it at the moment, I've made a note that I'll document it in the manual (which I'll HOPEFULLY bring into a mergeable state soon). FWIW this problem is not really new, since `installPhase` also behaves differently depending on `isLibrary`.

Edit: `isExecutable` is informational in a way; i.e. setting `isExecutable = false` will not actually prevent it from being installed. :/
