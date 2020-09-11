From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Fri, 11 Sep 2020 11:16:09 +0000
Message-ID: <97702.c691034211@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-691034211
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or you can use /tmp_2 as attribute name and set tmp_2.path = "/tmp"

This invalidates the benefit of merging/overwriting.

As it currently stands I think this PR makes `tmpfiles` more difficult to work with than the current implementation. If I consider all the modules that use `tmpfiles` and how the defaults often aren't sufficient - this PR doesn't address the overwriting/merging problem people face. Additionally to that you should consider how many `tmpfiles` rules are added via packages now, so those can't be merged in either as they are textual values taken from upstream.

In summary, to reiterate, attribute sets most often provide value because of merging/overwriting and I would expect merging/overwriting to be the main motivation for rewriting this option - this PR makes makes overwriting more confusing to the end user.
