From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Warn about options without type
Date: Thu, 09 Dec 2021 18:49:47 +0000
Message-ID: <127066.c990127670@nixpkgs.nixlore.dev>
In-Reply-To: <127066@nixpkgs.nixlore.dev>
References: <127066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127066#issuecomment-990127670
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm having second thoughts. With this we're essentially telling people to always specify a type, but at least one of the main reasons we want to do this is that the fallback type of `types.unspecified` has bad behavior (similar to `types.attrs`).

An alternative to fix this problem is to change the default type to something that doesn't have bad behavior, like `types.anything` from https://github.com/NixOS/nixpkgs/pull/97119. Then it would not be a problem to specify no type.
