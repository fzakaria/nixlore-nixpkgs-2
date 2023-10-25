From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Wed, 25 Oct 2023 19:41:52 +0000
Message-ID: <251299.c1779939332@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#issuecomment-1779939332
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this break "identity cross compilation"? I.e. forcing a round of cross bootstrapping even though `buildPlatform == hostPlatform`.

This is funny to me because I sort of wanted to go in the opposite direction: the native bootstraps do not need all these stages, instead there should be just one "with bootstrapping tools" stage and then one "without bootstrapping tools" stage.

But I am willing to do this because I don't yet have time to do rework things as I have wanted to for years, and @amjoseph-nixpkgs is motivated and does have time for putting in the work.
