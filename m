From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lemmy: Support secret options"
Date: Mon, 03 Jul 2023 10:33:38 +0000
Message-ID: <241200.c1617865519@nixpkgs.nixlore.dev>
In-Reply-To: <241200@nixpkgs.nixlore.dev>
References: <241200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241200#issuecomment-1617865519
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussion in the NixOS Dev matrix channel I've come up with a succinct problem description:
It's a problem of an unbounded impurity vs a bounded one.

The current semantics are "merge declarative NixOS configuration with yeet config" which is too much.
If this was a granularly scoped option _only_ allowing you to point to an impure secret, not an entire config it would be much better.
