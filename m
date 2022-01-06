From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: copy channels before system eval
Date: Thu, 06 Jan 2022 10:34:45 +0000
Message-ID: <153620.r845493069@nixpkgs.nixlore.dev>
In-Reply-To: <153620@nixpkgs.nixlore.dev>
References: <153620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153620#pullrequestreview-845493069
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fairly minor change. `nix-env -p` is a reasonably simple command, so I don't expect any issues from running it earlier and the commands that now run after it either need it (nix-build) or don't interact with it (`nix-env -p` on another profile).
An external change is only observable when the build fails and the caller ignores the exit status, which is the obvious way to detect a failed install. We don't make any claims about the state of the system in such a case.

Reviewed-by: roberth <roberth@users.noreply.github.com>
