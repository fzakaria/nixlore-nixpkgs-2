From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Mon, 04 Dec 2023 17:14:59 +0000
Message-ID: <199504.c1839106584@nixpkgs.nixlore.dev>
In-Reply-To: <199504@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#issuecomment-1839106584
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes #168828 in a much more elegant way.

It would have been nice if I was pinged since I didn't know about this change until now.

One question: Are priorities still respected with the custom merge function? So if module A were to set `"net.core.rmem_max" = mkDefault 42` and module B were to set `"net.core.rmem_max" = 7` would 7 be the actual value, like one might expect? This also determines whether `mkForce` still works.
