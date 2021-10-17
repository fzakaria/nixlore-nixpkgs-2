From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: run checks late
Date: Sun, 17 Oct 2021 12:43:36 +0000
Message-ID: <141933.c945112115@nixpkgs.nixlore.dev>
In-Reply-To: <141933@nixpkgs.nixlore.dev>
References: <141933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141933#issuecomment-945112115
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a good change, but it is huge. It breaks various pieces of documentation, some of which we don't control. I think this should be opt-in for some time. I would also suggest to create an RFC, which can serve as a central document for this change and it makes the change more visible.

Perhaps it's also a good idea to save and check the hashes of the working directory and/or the outputs. This way we can fail a build if such a problem occurs, allowing it to be fixed rather than go unnoticed. This would be particularly valuable around `installCheckPhase`. See also #120053
