From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable jit support for rubyMinimal - to reduce closure size significantly
Date: Fri, 12 Jun 2020 05:55:59 +0000
Message-ID: <89445.c643081163@nixpkgs.nixlore.dev>
In-Reply-To: <89445@nixpkgs.nixlore.dev>
References: <89445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89445#issuecomment-643081163
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The goal is to make the 1 or 2 pure ruby scripts I have on my system not pull gcc, as they do today

But what is the reason? You're likely to have a version of ruby that includes gcc on your system anyway, so you don't really save any space. And the use-case would be plain ruby scripts with only the gems that don't require system libraries. We have no users in nixpkgs of `rubyMinimal` presumably because it's rather pointless. And while of course we can strip gcc from rubyMinimal (there's no harm), I'd rather say drop `rubyMinimal` instead.
