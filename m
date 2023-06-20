From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.modules: usage of newly-private `pushDownProperties` function
Date: Tue, 20 Jun 2023 12:42:38 +0000
Message-ID: <238592.c1598699298@nixpkgs.nixlore.dev>
In-Reply-To: <238592@nixpkgs.nixlore.dev>
References: <238592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238592#issuecomment-1598699298
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, thank you, that issue looks quite similar.

Yes, that kind of interface would be very helpful. I would have proposed the function naming `mkInclude`/`mkExclude` (perhaps suffixed with `Attrs`) depending on whether it lists the attributes to keep or remove. But if I understand your argument correctly, a `mkExclude` would keep the risk of infinite recursion unnecessarily high, if consumers of the module set options conditionally on the value of not-exluded-but-not-set options? A `mkInclude`/`mkDynamicMerge` is sufficient for my usecase, and I like the more fine-grained attribute selection, it looks more convenient than my current `pushDownProperties` usage.
