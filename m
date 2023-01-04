From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Wed, 04 Jan 2023 13:53:40 +0000
Message-ID: <208299.c1370956662@nixpkgs.nixlore.dev>
In-Reply-To: <208299@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#issuecomment-1370956662
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback!

> It could be really nice if this PR also address this problem but I also understand that it is not trivial. When I thought to it several month ago I went into two possible solutions (with the help of @RaitoBezarius ) :
> 
> * Creating a new derivation with everything packaged together (creating a `withTemplate` function that return the right derivation that vendors everything)
> * Patching the template to get the dokuwiki path at runtime through an environment variable (I believe this is quite dirty)

I have implemented something comparable to your first proposal, but opted to make it a bite more flexible. Using `dokuwiki.combine` it is possible to pass templates and plugins (even tho in my prod deployment all plugins seem to work fine, but that way we can hopefully just prevent issues like these in the future). Without the `basePackage`, any previous overrides (e.g. `dw_with_acronyms`) would not get applied, causing the acronyms test to fail.
I am not sure wehter moving everything dokuwiki-building related into the package definition is correct, but having everything package-building-related in one place seemed sensible to me.

---

Somewhat unrelated since I initially forgot: Pinging @onny and @dali99 as module maintainers for a review.
