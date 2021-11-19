From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmbootstrap: 1.30.0 -> 1.39.0
Date: Fri, 19 Nov 2021 12:14:53 +0000
Message-ID: <146576.r811137994@nixpkgs.nixlore.dev>
In-Reply-To: <146576@nixpkgs.nixlore.dev>
References: <146576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146576#pullrequestreview-811137994
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there are a few more tests added in pmbootstrap between 1.30 and 1.39 I looked into the disabledTests and whether it was actually working. It looks like no tests are running because `checkPhase` has been overwritten by what belongs in `preCheck` in the original init pr. If you fix this, I think one of the new tests fails in the sandbox and needs to be added to `disabledTests`.
