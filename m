From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: remove
Date: Fri, 17 Feb 2023 12:06:58 +0000
Message-ID: <209586.c1434549195@nixpkgs.nixlore.dev>
In-Reply-To: <209586@nixpkgs.nixlore.dev>
References: <209586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209586#issuecomment-1434549195
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should definitely remove the alias from this PR, not least because there are implementation-specific configuration options you can pass and it would be very confusing to any users who are doing that if the backend implementation was completely swapped out.

The alias in this PR is a `throw`, so it alerts the user that manual intervention is needed and suggests them that they can switch to some similar software. If it were an alias that just pointed the removed package to the other, I'd agree, but in this case, this is the way we solve this. Dropping the alias just gives a less helpful evaluation error.

However, we can obviously rephrase the text of the `throw`, if you disagree with it.

Personally, I'm just here because of #210452, which is related, because `buildDotNet` currently uses `openssl_1_1`, because it still supports .NET 3.1. At least that's my understanding of the situation.
