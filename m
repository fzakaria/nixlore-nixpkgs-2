From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Wed, 15 Feb 2023 09:37:45 +0000
Message-ID: <215482.c1431020384@nixpkgs.nixlore.dev>
In-Reply-To: <215482@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#issuecomment-1431020384
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's "just" 18k but even 80k wouldn't be *that* much. Theoretically, it can even be parallelised but I don't think Nix does that.

IO access is usually quite a bit more expensive than a linear iteration over some values in RAM but at just 4 directories, that likely won't amount to much.

You could benchmark it but, really, it doesn't matter that much. I don't get why we even bothered optimising this. Use what's more readable/understandable.
