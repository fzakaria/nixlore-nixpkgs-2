From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Sat, 08 Jul 2023 12:34:14 +0000
Message-ID: <232963.c1627222642@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1627222642
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Security updates have to go through the triaging channels: https://matrix.to/#/#security:nixos.org so committers can examine them, react, etc.

Good to know! I'll hang out there and mention relevant k3s PRs in the future!

> Also, what makes it extra harder in the situation of k3s is the testing story for this piece of software is highly unknown for me, is approval from package maintainers enough to proceed? Is there any integration testing, etc. ?

k3s testing is, at this point, decent. We have integration tests that verify a cluster comes up, containers run, and pod-networking works (`nix build '.#k3s_1_26.tests.multi-node'`), and I typically trust that if those tests pass, it's good enough to merge.

> Anyway, I think the situation proves a bit my point on knownVulnerabilities :)

Would those be merged quicker? It's not like a PR to do that will do any good unless it's merged much quicker.

To me, it seems like if we have a fix for a CVE, and also a "knownVulnerabilities" marker, it feels like we should bias towards merging the fix whenever possible.

(edit: also, thank you @RaitoBezarius, very much appreciate the help and references and talking through this! I don't want to sound un-grateful for your help here!)
