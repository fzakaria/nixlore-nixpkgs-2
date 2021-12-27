From: "aadibajpai" <aadibajpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tzlocal: disable test_assert_tz_offset test on darwin
Date: Mon, 27 Dec 2021 00:36:34 +0000
Message-ID: <152300.c1001265264@nixpkgs.nixlore.dev>
In-Reply-To: <152300@nixpkgs.nixlore.dev>
References: <152300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152300#issuecomment-1001265264
X-GitHub-Login: aadibajpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about disabling only the failing test? https://github.com/regebro/tzlocal/blob/master/tests/test_tzlocal.py#L136 I think this fails because the local offset and system offset don't match because of sandboxing as the test is run, since the system offset in the failing test is 0 which means it defaults to UTC
