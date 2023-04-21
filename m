From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache-kafka connected to local zookeeper often fails to start up
Date: Fri, 21 Apr 2023 06:15:26 +0000
Message-ID: <127226.c1517319198@nixpkgs.nixlore.dev>
In-Reply-To: <127226@nixpkgs.nixlore.dev>
References: <127226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127226#issuecomment-1517319198
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re. KRaft, I have put up a PR for a -- hopefully -- unopinionated way of achieving this. I don't think I like making assumptions on where the controller lives whether or not it's Zookeeper or KRaft -- colocation is incidental from the POV of NixOS, I think. Not that it's a huge deal to place a systemd ordering, but it's also not a huge deal on the user end.

Regardless, PTAL at #203987 and the PR #224611 -- maybe I am moving in the wrong direction by making the module _less_ smart, but I personally think it makes us (as in nixpkgs/NixOS) more flexible.
