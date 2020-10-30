From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Fri, 30 Oct 2020 03:04:17 +0000
Message-ID: <100707.c719142507@nixpkgs.nixlore.dev>
In-Reply-To: <100707@nixpkgs.nixlore.dev>
References: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707#issuecomment-719142507
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking a little about this and seems like we're not really approaching this with an proper end-goal in mind. This particular PR will fix the issue right now by bumping Qt for kdeApplications, but next time there's an update, we are surely going to have to deal with this again in some shape or form.

How about propagating the Qt version from the transitive dependencies vs those that have direct dependencies on Qt? This way anything that needs Qt either depends on it directly (and can depend on a specific version) or it will otherwise get the Qt of its dependenc(y|ies)?
