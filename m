From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.trivial: add earliestReleaseIsoDate and earliestReleaseIsoDateTime
Date: Wed, 04 Jan 2023 19:09:04 +0000
Message-ID: <208827.c1371313207@nixpkgs.nixlore.dev>
In-Reply-To: <208827@nixpkgs.nixlore.dev>
References: <208827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208827#issuecomment-1371313207
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this isn't that great to have. A big problem with this is that it leads to build dates seemingly being in the past when certain security patches didn't even exist yet. Imagine a critical security fix is released, the release channel is patched, but the build date says it was built months ago. This could then lead to users having to double check whether the patch is actually applied. Compared to unix epoch 0, where it's clear that the build time is obviously wrong.
