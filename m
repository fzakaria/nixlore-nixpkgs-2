From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Tue, 28 Sep 2021 07:59:35 +0000
Message-ID: <136909.c928950079@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-928950079
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a slight preference for the "in-band" approach because it can be handled as a single attribute, moving the overhead of documentation to the documentation logic only. In this regard the current `default` and `defaultText` are optimal, because `default` is used in the normal use case, whereas `defaultText` is only used for documentation.

While the overhead of "out-of-band" may be small, it is multiplied across many options and multiplied again by many tests and configurations. I can also see another attribute emerge for the potential migration from docbook to markdown.
Performance of the module system isn't great and I don't want it to become more of a barrier for testing.

> In any case, I think using literalExample for defaults is confusing and currently doesn't help distinguish 2 and 3, so it should be dropped.

It _will_ help distinguish between 2 and 3 when you add English, so it should not be dropped. A plain string should be considered invalid, because we can't guess what it is; explicit is good.
