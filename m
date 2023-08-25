From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Fri, 25 Aug 2023 17:38:49 +0000
Message-ID: <246963.c1693717269@nixpkgs.nixlore.dev>
In-Reply-To: <246963@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#issuecomment-1693717269
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I roughly understand what happened now: the only reason that reverting this PR works for me is because here `flit-core` is introduced as a build dependency. It may be that `python2.7-flit-core` has been failing forever, but I wouldn't notice that because it never entered my dependency tree before. So yeah, the culprit should be `flit-core` all along, but I dismissed it too early based on its recent commit history... ninja-python should be fine on its own!
