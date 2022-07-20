From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pleroma: fix create release cookie
Date: Wed, 20 Jul 2022 09:42:39 +0000
Message-ID: <182063.c1190059836@nixpkgs.nixlore.dev>
In-Reply-To: <182063@nixpkgs.nixlore.dev>
References: <182063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182063#issuecomment-1190059836
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a long story behind this, but basically the file doesn't have to exist at all, and I would not really like to make any half-baked changes without agreeing on the desired end result.


When building this mechanism, we assumed that it would take $RELEASE_COOKIE as a file and read its contents.
But this is not the case. Currently the release cookie is the string "/var/lib/pleroma/.cookie". So the proper creation of this file can't actually fix anything because it never attempts to read it.

And all changes to the mechanism so far (wrapping the pleroma starter script so that it behaves like we initially expected) failed because of missing consensus of the end result.
