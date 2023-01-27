From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse,mautrix-facebook: fix runtime inclusion of python3 systemd
Date: Fri, 27 Jan 2023 02:16:06 +0000
Message-ID: <212391.c1405934898@nixpkgs.nixlore.dev>
In-Reply-To: <212391@nixpkgs.nixlore.dev>
References: <212391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212391#issuecomment-1405934898
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was my fault, I screwed up.  Thank you for cleaning up the mess.

> I am wondering myself why this easy to spot mistake was not caught in review.

Because it's not easy to spot.  The `systemd` there comes from a `with python3.pkgs`.  Dynamic scoping (`with`) is fundamentally error prone.  The `with` construct should be avoided when possible, and applied to small subexpressions (not entire derivations) elsewhere.

But crapping on reviewers here is not cool.
