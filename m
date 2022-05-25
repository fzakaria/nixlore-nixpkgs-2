From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unstableGitUpdater: fix updating fetchzip-based sources
Date: Wed, 25 May 2022 05:54:56 +0000
Message-ID: <174291.c1136759530@nixpkgs.nixlore.dev>
In-Reply-To: <174291@nixpkgs.nixlore.dev>
References: <174291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174291#issuecomment-1136759530
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think there is much we could have done to detect this. Ideally, we would have tests for the `unstableGitUpdater` but as is, the function is not very testable. It would also have to be in top-level so that `nix-review` is able to run them – but `nix-review` is often not very practical.

As for prevention, we could have anticipated that presence of `url` attribute might not be the most stable thing for detecting the Git repo.
